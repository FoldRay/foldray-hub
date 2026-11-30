import { createServer } from 'node:http';

function monthGrid(year, month) {
  // setUTCFullYear preserves years 1–99, which Date.UTC would treat as 1901–1999.
  const date = new Date(0);
  date.setUTCFullYear(year, month - 1, 1);
  const leading = (date.getUTCDay() + 6) % 7;
  date.setUTCFullYear(year, month, 0);
  const days = date.getUTCDate();

  return Array.from({ length: Math.ceil((leading + days) / 7) }, (_, week) =>
    Array.from({ length: 7 }, (_, column) => {
      const day = week * 7 + column - leading + 1;
      return day >= 1 && day <= days ? day : null;
    })
  );
}

function send(response, status, result) {
  response.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8' });
  response.end(JSON.stringify(result) + '\n');
}

const server = createServer((request, response) => {
  const path = request.url.split('?')[0];
  if (!path.startsWith('/months/')) {
    return send(response, 404, { error: 'Use /months/YYYY-MM' });
  }
  if (request.method !== 'GET') {
    response.setHeader('Allow', 'GET');
    return send(response, 405, { error: 'Use GET' });
  }

  const match = /^\/months\/(\d{4})-(0[1-9]|1[0-2])$/.exec(path);
  if (!match || match[1] === '0000') {
    return send(response, 400, { error: 'Expected YYYY-MM with year 0001–9999 and month 01–12' });
  }
  const year = Number(match[1]);
  const month = Number(match[2]);
  send(response, 200, { year, month, weekStartsOn: 'monday', weeks: monthGrid(year, month) });
});

server.listen(3000, '127.0.0.1', () => {
  console.log('Month Grid API: http://127.0.0.1:3000/months/2028-02');
});
