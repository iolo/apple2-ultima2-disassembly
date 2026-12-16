// Fix the host random stream used for floating soft switch values.
let seed = 1986
Math.random = () => {
  seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0
  return seed / 4294967296
}
const fs = require('node:fs')
const { worker, board, m, s, step, key } = require('./emulator.cjs')
const drives = worker('devices/drivestate')
const player = process.argv[3]
const single = player === '--single'
if (
  !single && !drives.doSetEmuDriveNewData({
    index: 3,
    drive: 2,
    hardDrive: false,
    filename: player,
    diskData: new Uint8Array(fs.readFileSync(player)),
    isWriteProtected: false,
    motorRunning: false,
    diskHasChanges: false,
  })
)
  throw Error('player disk')
const diskData = new Uint8Array(fs.readFileSync(process.argv[2]))
if (
  !worker('devices/drivestate').doSetEmuDriveNewData({
    index: single ? 0 : 2,
    hardDrive: single,
    drive: 1,
    filename: single ? 'U2.hdv' : 'U2.DSK',
    status: '',
    motorRunning: false,
    diskHasChanges: false,
    isWriteProtected: false,
    diskData,
    lastAppleWriteTime: 0,
    cloudData: null,
    writableFileHandle: null,
    lastLocalFileWriteTime: 0,
  })
)
  throw Error('mount failed')
board.doBoot()
console.log(JSON.stringify(board.getSlotConfig()))
console.log(
  'ROM D000-FFFF',
  require('node:crypto')
    .createHash('sha256')
    .update(m.slice(0x11000, 0x14000))
    .digest('hex'),
)
const hex = (x) => x.toString(16)
const word = (p) => m[p] + 256 * m[p + 1]
const dump = (p, n) => Buffer.from(m.slice(p, p + n)).toString('hex')
const { SWITCHES, getSwitchState } = worker('softswitches')
const { onMouseVBL } = worker('devices/mouse')
const { addressGetTable, memGetRaw } = worker('memory')
const visited = new Set()
const log = []
let phase = 'boot'
let next = 0
const snapshot = (name) =>
  fs.writeFileSync('' + name + '.ram', m.slice(0, 65536))
for (const event of process.argv.slice(4)) {
  const [duration, ch] = event.split(':')
  // Explicit test fixtures run only in separate, disposable sessions.
  if (ch === 'dungeon' || ch === 'village') {
    m[0] = ch === 'dungeon' ? 25 : 38
    m[1] = ch === 'dungeon' ? 5 : 46
    key(32)
  } else if (ch === 'torch') {
    m[0x4e2e] = 1
    key(73)
  } else if (ch === 'npc') {
    m[0] = m[0x4d08]
    m[1] = m[0x4d28] + 1
    key(84)
  } else if (ch === 'launch') {
    m[0x11] = 0x28
    m[0x4eaf] = 0x20
    m[0x4e2c] = 5
    key(76)
  } else if (ch === 'end') {
    s.PC = 0x705f
  } else if (ch === 'swap') {
    if (
      !drives.doSetEmuDriveNewData({
        index: 2,
        drive: 1,
        hardDrive: false,
        filename: 'GALACTIC.DSK',
        diskData: new Uint8Array(fs.readFileSync(process.env.GALACTIC)),
        isWriteProtected: false,
        motorRunning: false,
        diskHasChanges: false,
      })
    )
      throw Error('swap')
  } else if (ch) key(parseInt(ch, 16))
  next += Number(duration) * 1e6
  while (s.cycleCount < next) {
    const pc = s.PC
    if (pc === 0xbf00) {
      const ret = word(0x101 + s.StackPtr)
      const cmd = m[ret + 1],
        p = word(ret + 2),
        f = word(p + 1)
      const name = [0xc0, 0xc1, 0xc4, 0xc6, 0xc8].includes(cmd)
        ? String.fromCharCode(...m.slice(f + 1, f + 1 + m[f]))
        : ''
      console.log(
        s.cycleCount,
        'MLI',
        hex(ret - 2),
        hex(cmd),
        hex(p),
        dump(p, 10),
        name,
      )
      if (cmd === 0xc8) phase = name
    }
    const page = addressGetTable[pc >>> 8]
    if (pc >= 0x100 && (pc < 0xc000 || (pc >= 0xd000 && page < 65536))) {
      const id =
        page +
        (pc & 255) +
        1048576 * memGetRaw(pc) +
        268435456 * memGetRaw(pc + 1)
      if (!visited.has(id)) {
        visited.add(id)
        const bytes = Buffer.from(
          [0, 1, 2].map((i) => memGetRaw((pc + i) & 65535)),
        ).toString('hex')
        log.push([
          s.cycleCount,
          phase,
          hex(pc),
          bytes,
          getSwitchState(),
          hex(page),
        ])
      }
    }
    if (step() <= 0) throw Error('CPU stopped at ' + hex(pc))
    const visible = s.cycleCount % 17030 >= 4550
    if (!visible && SWITCHES.VBLINV.isSet) onMouseVBL()
    SWITCHES.VBLINV.isSet = visible
  }
  console.log(
    next,
    hex(s.PC),
    phase,
    dump(0, 2),
    dump(0x4e13, 2),
    dump(0x11, 2),
    dump(0x1f89, 3),
  )
  snapshot(next)
}
fs.writeFileSync('trace.json', JSON.stringify(log))
const saved = drives.getDriveDataByIndex(single ? 0 : 3)
if (!single) saved.fill(0, 8, 12) // omit optional WOZ CRC after writes
fs.writeFileSync(single ? 'saved.hdv' : 'saved.woz', saved)
process.exit()
