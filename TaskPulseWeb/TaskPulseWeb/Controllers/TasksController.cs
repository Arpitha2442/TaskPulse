using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using TaskPulseWeb.Data;
using TaskPulseWeb.Models;

namespace TaskPulseWeb.Controllers
{
    public class TasksController : Controller
    {
        private readonly AppDbContext _context;

        public TasksController(AppDbContext context)
        {
            _context = context;
        }

        // GET: /Tasks
        public async Task<IActionResult> Index()
        {
            var tasks = await _context.Tasks
                .Include(t => t.AssignedUser)
                .Include(t => t.Sprint)
                .OrderByDescending(t => t.TaskID)
                .ToListAsync();

            return View(tasks);
        }

        // GET: /Tasks/Create
        public async Task<IActionResult> Create()
        {
            await PopulateDropdownsAsync();
            return View(new TaskItem
            {
                TaskType = "Feature",
                Priority = "Medium",
                Status = "To Do",
                DueDate = DateTime.Today.AddDays(7),
                ActualHours = 0
            });
        }

        // POST: /Tasks/Create
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create(
            [Bind("Title,TaskType,Priority,Status,AssignedTo,SprintID,EstimatedHours,ActualHours,DueDate")] TaskItem taskItem)
        {
            if (ModelState.IsValid)
            {
                taskItem.ActualHours ??= 0;
                _context.Add(taskItem);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }

            await PopulateDropdownsAsync(taskItem.AssignedTo, taskItem.SprintID);
            return View(taskItem);
        }

        // GET: /Tasks/Edit/5
        public async Task<IActionResult> Edit(int? id)
        {
            if (id == null) return NotFound();

            var taskItem = await _context.Tasks.FindAsync(id);
            if (taskItem == null) return NotFound();

            await PopulateDropdownsAsync(taskItem.AssignedTo, taskItem.SprintID);
            return View(taskItem);
        }

        // POST: /Tasks/Edit/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Edit(
            int id,
            [Bind("TaskID,Title,TaskType,Priority,Status,AssignedTo,SprintID,EstimatedHours,ActualHours,DueDate")] TaskItem taskItem)
        {
            if (id != taskItem.TaskID) return NotFound();

            if (ModelState.IsValid)
            {
                taskItem.ActualHours ??= 0;
                try
                {
                    _context.Update(taskItem);
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    if (!await _context.Tasks.AnyAsync(e => e.TaskID == taskItem.TaskID))
                        return NotFound();
                    throw;
                }
                return RedirectToAction(nameof(Index));
            }

            await PopulateDropdownsAsync(taskItem.AssignedTo, taskItem.SprintID);
            return View(taskItem);
        }

        // GET: /Tasks/Delete/5
        public async Task<IActionResult> Delete(int? id)
        {
            if (id == null) return NotFound();

            var taskItem = await _context.Tasks
                .Include(t => t.AssignedUser)
                .Include(t => t.Sprint)
                .FirstOrDefaultAsync(t => t.TaskID == id);

            if (taskItem == null) return NotFound();

            return View(taskItem);
        }

        // POST: /Tasks/Delete/5
        [HttpPost, ActionName("Delete")]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> DeleteConfirmed(int id)
        {
            var taskItem = await _context.Tasks.FindAsync(id);
            if (taskItem != null)
            {
                _context.Tasks.Remove(taskItem);
                await _context.SaveChangesAsync();
            }
            return RedirectToAction(nameof(Index));
        }

        private async Task PopulateDropdownsAsync(int? selectedUserId = null, int? selectedSprintId = null)
        {
            var users = await _context.Users.OrderBy(u => u.FullName).ToListAsync();
            var sprints = await _context.Sprints.OrderBy(s => s.SprintID).ToListAsync();

            ViewBag.Users = new SelectList(users, "UserID", "FullName", selectedUserId);
            ViewBag.Sprints = new SelectList(sprints, "SprintID", "SprintName", selectedSprintId);
        }
    }
}