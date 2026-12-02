import { runVampireRaw } from './docusaurus-site/static/vampire-runner/script.js';

export { parseArgs, shellQuote } from './docusaurus-site/static/vampire-runner/script.js';

export function runVampire(tptp, args, io = {}) {
  return runVampireRaw({ ...io, tptp, args });
}
