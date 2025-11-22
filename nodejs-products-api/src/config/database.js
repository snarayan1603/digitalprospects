const { Sequelize } = require('sequelize');
require('dotenv').config();

const sequelize = new Sequelize(
  process.env.DB_NAME || 'ProductsDb',
  process.env.DB_USERNAME || 'sa',
  process.env.DB_PASSWORD || 'YourPassword123!',
  {
    host: process.env.DB_HOST || 'localhost',
    port: process.env.DB_PORT || 1433,
    dialect: process.env.DB_DIALECT || 'mssql',
    logging: false,
    dialectOptions: {
      options: {
        useUTC: true,
        dateFirst: 1,
        trustServerCertificate: true,
        requestTimeout: 30000
      }
    },
    pool: {
      max: 5,
      min: 0,
      idle: 10000
    }
  }
);

module.exports = sequelize;
