// Load the local Apple2TS worker in Node without modifying its source tree.
const fs = require('node:fs')
const root = require('node:path').resolve(process.env.APPLE2TS || '../apple2ts')
const ts = require(root + '/node_modules/typescript')
require.extensions['.ts'] = (mod, file) =>
  mod._compile(
    ts.transpileModule(fs.readFileSync(file, 'utf8'), {
      compilerOptions: {
        target: ts.ScriptTarget.ES2022,
        module: ts.ModuleKind.CommonJS,
        esModuleInterop: true,
      },
    }).outputText,
    file,
  )
const worker = (name) => require(root + '/src/worker/' + name + '.ts')
const board = worker('motherboard')
const { memory: m } = worker('memory')
const { s6502: s } = worker('instructions')
const { processInstruction: step } = worker('cpu6502')
const { sendTextToEmulator: key } = worker('devices/keyboard')
worker('worker2main').setIsTesting()
board.doSetMachineName('APPLE2EE')
board.doSetSlotConfig({ ...board.getSlotConfig(), 4: 'none', 5: 'none' })
module.exports = { worker, board, m, s, step, key }
