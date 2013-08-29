using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using DevExpress.XtraEditors;

namespace CABDevExpress
{
    public delegate bool ValidateLogin(string user, string pass);

    public partial class LoginForm : DevExpress.XtraEditors.XtraForm
    {
        public ValidateLogin OnValidateLogin;

        public string User
        {
            get
            {
                return txtLogin.Text;
            }
        }

        public string Password
        {
            get
            {
                return txtPassword.Text;
            }
        }

        public LoginForm()
        {
            InitializeComponent();
        }

        private void btnLogin_Click(object sender, EventArgs e)
        {
            if (OnValidateLogin == null) 
            {
                DialogResult = DialogResult.Cancel;
                Close();
            }

            if (OnValidateLogin(txtLogin.Text, txtPassword.Text)) 
            {
                DialogResult = DialogResult.OK;
                Close();
            }
        }
    }
}