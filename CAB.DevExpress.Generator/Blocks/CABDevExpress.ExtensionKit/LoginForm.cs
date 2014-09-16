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
    public delegate bool ResetPasswordDelegate();
    public delegate bool RequestAccountDelegate();



    public partial class LoginForm : DevExpress.XtraEditors.XtraForm
    {
        public ValidateLogin OnValidateLogin;

        public ResetPasswordDelegate OnResetPassword;
        public RequestAccountDelegate OnRequestAccount;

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

        private void txtLogin_ButtonClick(object sender, DevExpress.XtraEditors.Controls.ButtonPressedEventArgs e)
        {
            if (OnRequestAccount != null)
            {
                OnRequestAccount();
            }
        }

        private void txtPassword_ButtonClick(object sender, DevExpress.XtraEditors.Controls.ButtonPressedEventArgs e)
        {
            if (OnResetPassword != null)
            {
                OnResetPassword();
            }
        }
    }
}