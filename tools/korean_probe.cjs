// Inserted before trace.cjs in a temporary folder. Count physical page hits,
// retaining banked LC offsets. No probes on host snapshot or fixture accesses.
const sites = {}, phases = [], calls = []
let state, pending
function begin(name) {
  state = {name, read:new Set(), write:new Set(), switches:{}, minSP:255}
  phases.push(state)
}
begin('boot')
function access(addr, base, write) {
  if ((addr >>> 8) === 0xc0) {
    if (addr <= 0xc00f && write || addr >= 0xc080 && addr <= 0xc08f ||
        addr >= 0xc050 && addr <= 0xc057) {
      const k = (write ? 'W':'R') + addr.toString(16)
      state.switches[k] = (state.switches[k] || 0)+1
    }
  } else if (base < 0x27f00) {
    (write ? state.write : state.read).add(base >>> 8)
  }
}
globalThis.koGet = (a,b)=>access(a,b,false)
globalThis.koSet = (a,b)=>access(a,b,true)
function mli(cmd,p,name) {
  if (cmd === 0xc8) begin(name)
  if ([0xc8,0xca,0xcb,0x80,0x81].includes(cmd))
    calls.push([phase,hex(cmd),hex(p),hex(word(p+2)),word(p+4),name].join(' '))
}
function inspect(pc) {
  if(s.StackPtr < state.minSP) state.minSP=s.StackPtr
  if(pending && pc===pending.resume && s.StackPtr===pending.sp){
    pending.info.returns=(pending.info.returns||0)+1
    pending=undefined
  }
  if (![0x100,0x9700,0x970f,0x400c,0x400f,0x6738,0x6587,0x4006,0x9712,0x98d1,0x998f,0x5ae9,0x4012].includes(pc)) return
  const caller = word(0x101+s.StackPtr)-2
  if(m[caller] !== 0x20 || word(caller+1)!==pc) return
  let id=hex(pc)+'/'+hex(caller)
  if(pc===0x5ae9) id+='/'+phase+'/'+s.Accum
  if(pc===0x4012) id+='/'+s.Accum
  const mode = SWITCHES.TEXT.isSet ? 'TEXT' : SWITCHES.HIRES.isSet ? 'HGR' : 'LORES'
  const context=mode+(SWITCHES.MIXED.isSet?'+mixed':'')+' '+dump(32,6)
  const info = sites[id] ??= {hits:0,first:context}
  info.hits++
  if([0x100,0x6738,0x6587,0x4006].includes(pc)){
    if(pending) throw Error('unmatched return '+id)
    info.resume=m.indexOf(0,caller+3)+1
    pending={resume:info.resume,sp:(s.StackPtr+2)&255,info}
  }
  if(!context.startsWith('HGR ')) info.exception=context
}
function ranges(pages) {
  const result=[]
  for(const p of [...pages].sort((a,b)=>a-b)){
    const last=result.at(-1)
    if(last && last[1]===p) last[1]++
    else result.push([p,p+1])
  }
  return result.map(([a,b])=>hex(a)+'-'+hex(b)).join(' ')
}
function finish() {
  for(const p of phases){
    p.read=ranges(p.read)
    p.write=ranges(p.write)
  }
  const prodos = {machine:hex(m[0xbf98]), deviceList:dump(0xbf31,m[0xbf31]+2),
    slot3Drive2:hex(word(0xbf26)), auxLauncher:dump(0x18000,2)}
  fs.writeFileSync('probe.json',JSON.stringify({phases,calls,sites,prodos}))
}
