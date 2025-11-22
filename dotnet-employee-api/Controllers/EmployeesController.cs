using Microsoft.AspNetCore.Mvc;
using EmployeeApi.Models;
using EmployeeApi.Services;
using System.ComponentModel.DataAnnotations;

namespace EmployeeApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class EmployeesController : ControllerBase
    {
        private readonly IEmployeeService _employeeService;

        public EmployeesController(IEmployeeService employeeService)
        {
            _employeeService = employeeService;
        }

        /// <summary>
        /// Get all employees
        /// </summary>
        [HttpGet]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<ActionResult<IEnumerable<Employee>>> GetEmployees()
        {
            var employees = await _employeeService.GetAllEmployeesAsync();
            return Ok(employees);
        }

        /// <summary>
        /// Get employee by ID
        /// </summary>
        [HttpGet("{id}")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<ActionResult<Employee>> GetEmployee(int id)
        {
            var employee = await _employeeService.GetEmployeeByIdAsync(id);
            
            if (employee == null)
            {
                return NotFound(new { message = "Employee not found", id });
            }

            return Ok(employee);
        }

        /// <summary>
        /// Create a new employee
        /// </summary>
        [HttpPost]
        [ProducesResponseType(StatusCodes.Status201Created)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        public async Task<ActionResult<Employee>> CreateEmployee([FromBody] CreateEmployeeDto dto)
        {
            // Validate input
            if (string.IsNullOrWhiteSpace(dto.Name) || dto.Name.Length > 100)
                return BadRequest(new { message = "Name is required and must be 1-100 characters" });
            
            if (string.IsNullOrWhiteSpace(dto.Email))
                return BadRequest(new { message = "Email is required" });
            
            if (string.IsNullOrWhiteSpace(dto.Department) || dto.Department.Length > 100)
                return BadRequest(new { message = "Department is required and must be max 100 characters" });
            
            if (dto.Salary < 0)
                return BadRequest(new { message = "Salary cannot be negative" });

            try
            {
                var employee = new Employee
                {
                    Name = dto.Name,
                    Email = dto.Email,
                    Department = dto.Department,
                    Salary = dto.Salary
                };

                var createdEmployee = await _employeeService.CreateEmployeeAsync(employee);
                return CreatedAtAction(nameof(GetEmployee), new { id = createdEmployee.Id }, createdEmployee);
            }
            catch (InvalidOperationException ex)
            {
                return Conflict(new { message = ex.Message });
            }
            catch (ArgumentException ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Update an existing employee
        /// </summary>
        [HttpPut("{id}")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        [ProducesResponseType(StatusCodes.Status409Conflict)]
        public async Task<IActionResult> UpdateEmployee(int id, [FromBody] CreateEmployeeDto dto)
        {
            // Validate input
            if (string.IsNullOrWhiteSpace(dto.Name) || dto.Name.Length > 100)
                return BadRequest(new { message = "Name is required and must be 1-100 characters" });
            
            if (string.IsNullOrWhiteSpace(dto.Email))
                return BadRequest(new { message = "Email is required" });
            
            if (string.IsNullOrWhiteSpace(dto.Department) || dto.Department.Length > 100)
                return BadRequest(new { message = "Department is required and must be max 100 characters" });
            
            if (dto.Salary < 0)
                return BadRequest(new { message = "Salary cannot be negative" });

            try
            {
                var employee = new Employee
                {
                    Name = dto.Name,
                    Email = dto.Email,
                    Department = dto.Department,
                    Salary = dto.Salary
                };

                var result = await _employeeService.UpdateEmployeeAsync(id, employee);
                
                if (!result)
                {
                    return NotFound(new { message = "Employee not found", id });
                }

                var updatedEmployee = await _employeeService.GetEmployeeByIdAsync(id);
                return Ok(updatedEmployee);
            }
            catch (InvalidOperationException ex)
            {
                return Conflict(new { message = ex.Message });
            }
        }

        /// <summary>
        /// Delete an employee
        /// </summary>
        [HttpDelete("{id}")]
        [ProducesResponseType(StatusCodes.Status204NoContent)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<IActionResult> DeleteEmployee(int id)
        {
            var result = await _employeeService.DeleteEmployeeAsync(id);
            
            if (!result)
            {
                return NotFound(new { message = "Employee not found", id });
            }

            return NoContent();
        }
    }

    /// <summary>
    /// DTO for creating/updating an employee
    /// </summary>
    public class CreateEmployeeDto
    {
        [Required(ErrorMessage = "Name is required")]
        [StringLength(100, MinimumLength = 1)]
        public string Name { get; set; }

        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid email format")]
        public string Email { get; set; }

        [Required(ErrorMessage = "Department is required")]
        [StringLength(100)]
        public string Department { get; set; }

        [Range(0, double.MaxValue, ErrorMessage = "Salary must be a positive number")]
        public decimal Salary { get; set; }
    }
}
