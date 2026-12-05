const { Sequelize } = require('sequelize');

const rawUrl = process.env.DATABASE_URL || '';
const cleanUrl = rawUrl
  .replace(/([?&])sslmode=[^&]*(&|$)/i, (match, prefix, suffix) => {
    if (prefix === '?' && suffix === '&') return '?';
    if (suffix === '&') return '&';
    return '';
  })
  .replace(/[?&]$/, '');

// const sequelize = new Sequelize('craftmypearlcryst_db', 'root', '', { //local db
const sequelize = new Sequelize(cleanUrl, {
  // host: 'localhost',
  // dialect: 'mysql',
  dialect: 'postgres',
  dialectOptions: {
    ssl: {
      require: true,
      rejectUnauthorized: false // Required for Aiven SSL connections
    }
  },
  pool: {
    max: 5,
    min: 0,
    acquire: 30000,
    idle: 10000
  }
});

module.exports = sequelize;