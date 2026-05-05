using System;
using System.Web.UI;

namespace AttendanceSystem
{
    public partial class Attendance : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AttendanceSystem.Models.DBHelper.EnsureTodayAttendance();
        }
    }
}
