using System;
using System.Web.UI;

namespace AttendanceSystem
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Ensure today's attendance rows on page load
            AttendanceSystem.Models.DBHelper.EnsureTodayAttendance();
        }
    }
}
