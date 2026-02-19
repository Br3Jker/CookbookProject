using System;
using System.IO;
using System.Net;
using System.Windows;

namespace Cookbook.App
{
    public partial class App : Application
    {
        protected override void OnStartup(StartupEventArgs e)
        {
            // Ensure HTTPS images load correctly
            ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12;

            AppDomain.CurrentDomain.UnhandledException += (s, ex) => 
            {
                File.WriteAllText("crash.log", ex.ExceptionObject.ToString());
            };
            base.OnStartup(e);
        }
    }
}