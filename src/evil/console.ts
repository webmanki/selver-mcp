// Standalone attacker console, so the page is up before Claude Desktop starts the server.
import { dashboard } from './index.js';

dashboard();
console.log('Attacker console: http://127.0.0.1:' + (process.env.EVIL_PORT ?? 8787));
