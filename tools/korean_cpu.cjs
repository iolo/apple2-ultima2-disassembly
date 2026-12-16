// Isolated execution in the same Apple2TS CPU and bank mapping as trace.cjs.
const fs = require('node:fs')
const assert = require('node:assert/strict')
const { worker, board, m, s, step } = require('./emulator.cjs')
const { SWITCHES } = worker('softswitches')
const { memGet } = worker('memory')
const root = process.argv[2] || 'build/korean'
const read = (name) => fs.readFileSync(root + '/' + name)
const stage = (name) => read('stage/' + name)
const labels = JSON.parse(read('labels.json'))
const glyphs = JSON.parse(read('glyphs.json'))
const pool = JSON.parse(read('pool.json'))
const ht = stage('HTXT')
const bits = Object.fromEntries(
  glyphs.map((g) => [g.char, Buffer.from(g.rows, 'hex')]),
)
const game = 'ULTIMA.II.OBJ'
const std = 'STD.SUBS.OBJ'
const bios = 'BIOS.SUBS'
const base = {
  [game]: 0x5000,
  [std]: 0x4000,
  [bios]: 0x9700,
  'MI.HELLO': 0x6000,
  CREATE: 0x6000,
  'PLY/STARS.OBJ': 0x8900,
  'PLY/END': 0x8900,
}
board.doBoot()
memGet(0xc082)
m.set(ht, 0xab00)
m.set(stage(bios), base[bios])
m.set(stage(std), base[std])
m.set(stage('KO'), 0xa120)
m.set(stage('UPDATE.OBJ'), 0xa900)
for (const g of glyphs)
  m.set(bits[g.char], g.address >= 0xd400 ? g.address - 4096 : g.address)
const scan = (y) => (y & 7) * 1024 + ((y >> 3) & 7) * 128 + (y >> 6) * 40
let id,
  low = 255,
  lcReads = 0
const expected = Buffer.alloc(8192)
function init(x = 0, y = 0, inverse = false) {
  m.set([0, 39, 0, 23, x, y], 32)
  m[0xdd] = inverse ? 0x3f : 0xff
  m.fill(0x5a, 0x2000, 0x4000)
  expected.fill(0x5a)
  m[0x1ff] = 0xcd
  m[0x197] = 0x73
  s.StackPtr = 0xfd
  s.PStatus = 0x24
  s.Accum = 0
  s.XReg = 47
  s.YReg = 0
}
function call(target) {
  m.set([32, target & 255, target >> 8], 0x300)
  run(0x300, 0x303)
}
function run(pc, stop) {
  s.PC = pc
  let n = 0
  while (s.PC !== stop) {
    if (++n > 2000000 || step() <= 0)
      throw Error(id + ' stuck at ' + s.PC.toString(16))
    low = Math.min(low, s.StackPtr)
    if (SWITCHES.BSRREADRAM.isSet) lcReads++
  }
  assert.equal(s.StackPtr, 0xfd, id)
  assert.equal(m[0x197], 0x73, id)
  assert.equal(m[0x1ff], 0xcd, id)
  assert(
    !SWITCHES.BSRREADRAM.isSet &&
      !SWITCHES.BSR_WRITE.isSet &&
      SWITCHES.BSRBANK2.isSet,
    id,
  )
  assert(ht.equals(m.subarray(0xab00, 0xb300)), id)
}
function paint(c, x, y) {
  const p = (128 + c.charCodeAt(0)) * 8
  const glyph = bits[c] || ht.subarray(p, p + 8)
  for (let j = 0; j < 8; j++)
    expected[scan(y * 8 + j) + x] = glyph[j] ^ (m[0xdd] === 255 ? 0 : 127)
}
function match() {
  const bad = expected.findIndex((b, i) => m[8192 + i] !== b)
  if (bad >= 0)
    throw Error(
      id +
        ' mismatch ' +
        (bad + 8192).toString(16) +
        ' expected ' +
        expected[bad] +
        ' actual ' +
        m[8192 + bad],
    )
}
function compare(text, x = 0, y = 0) {
  for (const c of text) {
    if (c === '\x07') continue
    if (c === '\n') {
      y++
      continue
    }
    if (c === '\r') {
      if (x !== 39) {
        y++
        x = 0
      }
      continue
    }
    if (x >= 40) {
      y++
      x = 0
    }
    paint(c, x++, y)
  }
  assert.equal(m[labels.invalid], 0, id)
  assert.deepEqual([m[36], m[37]], [x, y], id)
  match()
}
function area(path) {
  const page = stage(path)
  m.set(page, 0x4f00)
  m.set(page.subarray(0, 2), 0x4e13)
  m[0x4e37] = page[2] ? page[0] : 0
  m[labels.loaded] = 1
}
let messages = 0,
  signs = 0
for (const [key, entry] of Object.entries(pool)) {
  id = key
  const path = key.slice(0, key.lastIndexOf('/'))
  const index = key.slice(path.length + 1)
  init(0, 0, messages % 2 === 1)
  if (path.includes('/M/AP.')) continue
  if (path.includes('TLK.')) {
    m.set(stage(game), base[game])
    area(path)
    s.Accum = Number(index)
    call(0x5ae9)
  } else {
    m.set(stage(path), base[path])
    if (entry.caller) {
      run(entry.caller, entry.resume)
    } else if (index.startsWith('item-')) {
      s.Accum = parseInt(index.slice(5), 16)
      call(0x4012)
    } else {
      s.YReg = Number(index.split('-')[1])
      m[0xfd] = index.startsWith('pub') ? 0x5c : 0x60
      call(0x5af4)
    }
  }
  assert.equal(s.XReg, 47, key)
  compare(entry.text)
  messages++
}
for (const g of glyphs) {
  id = g.char
  init(1, 3, g.id % 2 === 1)
  s.XReg = g.id >> 8
  s.Accum = g.id & 255
  call(labels.draw_id)
  compare(g.char, 1, 3)
}
for (const [key, entry] of Object.entries(pool)) {
  if (!key.includes('/M/AP.')) continue
  id = key
  const path = key.slice(0, key.lastIndexOf('/'))
  const [x, y] = key.split('/').at(-1).split('-').map(Number)
  const ap = stage(path)
  area(path.replace('M/AP.', 'TLK.'))
  m.set(stage(path.replace('M/AP.', 'KO.')), 0x8700)
  // Isolate this sign, testing the real UPDATE tail and edge clipping.
  const n = m[entry.address]
  m.copyWithin(0x8703, entry.address, entry.address + n)
  m[0x8703 + n] = 0
  let count = m[0x8706]
  for (let start = 0; start < count; start += 18) {
    init(6, 18)
    m[2] = (x + start - 1) & 63
    m[3] = (y - 4) & 63
    m.fill(0, 0x4b00, 0x4c00)
    let i = 0
    for (let j = 0; j < count; j++) {
      const b = ap[y * 64 + x + j]
      if (b < 128 || b >= 232) continue
      const col = (j - start + 1) * 2
      if (col >= 0 && col < 39) m[0x4b00 + 81 + j - start] = (b >> 1) & 126
      for (let side = 0; side < 2; side++) {
        const c = entry.text[i++] || ' '
        if (col >= 39 || col + side < 1 || col + side >= 39) continue
        paint(' ', col + side, 8)
        paint(c, col + side, 9)
      }
    }
    call(0xaa93)
    assert.deepEqual([m[36], m[37]], [6, 18])
    match()
  }
  signs++
}
for (const bytes of [[0xfe], [0xff, 255], [1]]) {
  init()
  const p = labels.inline_ko
  m.set([32, p & 255, p >> 8, 2 + bytes.length, bytes.length, ...bytes], 0x300)
  run(0x300, 0x305 + bytes.length)
  assert.equal(m[labels.invalid], 1)
  match()
}
init()
m[labels.loaded] = 0
s.Accum = 1
call(labels.talk)
assert.equal(m[labels.invalid], 1)
match()
for (const len of [0, 1]) {
  init()
  area('PLY/TLK.21')
  m[0x4f03] = 255
  m[0x4fff] = len
  s.Accum = 1
  call(labels.talk)
  assert.equal(m[labels.invalid], 1)
  match()
}
id = 'window scroll'
init(30, 23)
m[33] = 29
m[34] = 20
for (let y = 160; y < 192; y++) {
  m.fill(y, 8192 + scan(y), 8192 + scan(y) + 30)
  expected.fill(y < 184 ? y + 8 : 128, scan(y), scan(y) + 30)
}
s.XReg = 0
call(labels.draw_id)
paint(glyphs[0].char, 0, 23)
match()
assert.deepEqual([m[36], m[37]], [1, 23])
s.Accum = 0x88
call(0x9712)
assert.equal(m[36], 0)
for (const g of glyphs) {
  const p = g.address >= 0xd400 ? g.address - 4096 : g.address
  assert(bits[g.char].equals(m.subarray(p, p + 8)))
}
assert(lcReads > 0)
assert.equal(messages + signs, Object.keys(pool).length)
console.log(
  JSON.stringify({ messages, signs, glyphs: glyphs.length, low, lcReads }),
)
process.exit()
