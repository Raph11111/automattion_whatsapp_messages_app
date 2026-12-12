module.exports = {
  apps: [
    {
      name: 'wa-scheduler',
      script: 'server.js',
      cwd: __dirname,
      autorestart: true,
      restart_delay: 5000,
      max_restarts: 50,
      min_uptime: '30s',
      // Chrome/Puppeteer leaks memory over days
      max_memory_restart: '1500M',
      time: true,
      out_file: 'logs/out.log',
      error_file: 'logs/error.log',
      merge_logs: true
    }
  ]
};
