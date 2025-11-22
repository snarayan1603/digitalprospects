const express = require('express');
const router = express.Router();
const productController = require('../controllers/productController');
const { validateCreateProduct, validateUpdateStock, handleValidationErrors } = require('../middleware/validation');

// GET all products
router.get('/', productController.getAllProducts);

// GET product by ID
router.get('/:id', productController.getProductById);

// POST create new product
router.post('/', validateCreateProduct, handleValidationErrors, productController.createProduct);

// PATCH update product stock
router.patch('/:id', validateUpdateStock, handleValidationErrors, productController.updateProductStock);

// PUT update entire product
router.put('/:id', validateCreateProduct, handleValidationErrors, productController.updateProduct);

// DELETE product
router.delete('/:id', productController.deleteProduct);

module.exports = router;
