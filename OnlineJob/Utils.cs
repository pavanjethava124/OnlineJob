using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace OnlineJob
{
    public class Utils
    {
        public static bool IsValidExtension(string fileName)
        {
            string ext = Path.GetExtension(fileName).ToLower();
            return ext == ".jpg" || ext == ".jpeg" || ext == ".png";
        }
        public static bool IsValidExtensionResume(string fileName)
        {
            string ext = Path.GetExtension(fileName).ToLower();
            return ext == ".doc" || ext == ".docx" || ext == ".pdf";
        }
    }
}