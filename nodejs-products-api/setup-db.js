require('dotenv').config();
const { Sequelize } = require('sequelize');

// First, connect to 'master' database to create ProductsDb
async function createDatabase() {
  const masterSequelize = new Sequelize(
    'master', // Connect to master database
    process.env.DB_USERNAME || 'sa',
    process.env.DB_PASSWORD || 'YourPassword123!',
    {
      host: process.env.DB_HOST || 'localhost',
      port: process.env.DB_PORT || 1433,
      dialect: 'mssql',
      logging: console.log,
      dialectOptions: {
        options: {
          useUTC: true,
          dateFirst: 1,
          trustServerCertificate: true,
          requestTimeout: 30000
        }
      }
    }
  );

  try {
    await masterSequelize.authenticate();
    console.log('✓ Connected to master database');

    // Create the ProductsDb database if it doesn't exist
    await masterSequelize.query(`
      IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'ProductsDb')
      CREATE DATABASE [ProductsDb];
    `);
    console.log('✓ ProductsDb database created or already exists');

    await masterSequelize.close();
    console.log('✓ Database setup completed successfully');
    process.exit(0);
  } catch (error) {
    console.error('✗ Error setting up database:', error.message);
    process.exit(1);
  }
}

createDatabase();
