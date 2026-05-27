// File: Masters/Site.Master.cs
using System;
using System.Web.UI;

namespace StudentMS.Web.Masters
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Highlight the active TreeView node based on current URL
            if (!IsPostBack)
            {
                string url = Request.Url.AbsolutePath;
                // Auto-selection is handled by SiteMapDataSource + TreeView
            }
        }
    }
}