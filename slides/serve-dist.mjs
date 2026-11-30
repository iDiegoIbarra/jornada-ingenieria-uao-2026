// Sirve la presentación compilada (dist/) sin internet.
// Uso: npm run offline  ->  http://localhost:4000  (presentador: http://localhost:4000/presenter)
import { createServer } from 'node:http';
import { readFile, stat } from 'node:fs/promises';
import { extname, join, normalize, resolve } from 'node:path';

const root = resolve('dist');
const port = Number(process.env.PORT ?? 4000);
const TYPES = {
  '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.css': 'text/css', '.svg': 'image/svg+xml',
  '.png': 'image/png', '.ttf': 'font/ttf', '.woff2': 'font/woff2', '.json': 'application/json', '.ico': 'image/x-icon',
};

createServer(async (request, response) => {
  const path = decodeURIComponent(new URL(request.url, 'http://x').pathname);
  let file = normalize(join(root, path));
  if (!file.startsWith(root)) { response.writeHead(403).end(); return; }
  const info = await stat(file).catch(() => null);
  // Rutas de la SPA (/1, /presenter, …) regresan index.html.
  if (!info || info.isDirectory()) file = join(root, 'index.html');
  try {
    response.writeHead(200, { 'Content-Type': TYPES[extname(file)] ?? 'application/octet-stream' });
    response.end(await readFile(file));
  } catch {
    response.writeHead(404).end('No encontrado');
  }
}).listen(port, () => {
  console.log(`\nPresentación sin internet: http://localhost:${port}`);
  console.log(`Modo presentador:          http://localhost:${port}/presenter\n`);
});
