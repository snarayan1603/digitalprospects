require('dotenv').config();
const { Sequelize } = require('sequelize');

// Create both databases
async function createDatabases() {
  const masterSequelize = new Sequelize(
    'master',
    'sa',
    'YourPassword123!',
    {
      host: 'localhost',
      port: 1433,
      dialect: 'mssql',
      logging: false,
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

    // Create EmployeeDb
    await masterSequelize.query(`
      IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'EmployeeDb')
      CREATE DATABASE [EmployeeDb];
    `);
    console.log('✓ EmployeeDb created or already exists');

    // Create ProductsDb
    await masterSequelize.query(`
      IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'ProductsDb')
      CREATE DATABASE [ProductsDb];
    `);
    console.log('✓ ProductsDb created or already exists');

    await masterSequelize.close();
    console.log('✓ Database setup completed successfully');
    process.exit(0);
  } catch (error) {
    console.error('✗ Error setting up database:', error.message);
    process.exit(1);
  }
}

createDatabases();
