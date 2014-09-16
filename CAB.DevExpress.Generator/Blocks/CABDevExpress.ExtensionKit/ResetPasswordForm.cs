using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Linq;
using System.Windows.Forms;
using DevExpress.XtraEditors;

namespace CABDevExpress
{
    public partial class ResetPasswordForm : DevExpress.XtraEditors.XtraForm
    {
        public bool IsResetRequest
        {
            get;
            set;
        }

        public bool IsResetComplete
        {
            get;
            set;
        }

        public string LoginName
        {
            get
            {
                return txtUserId.Text;
            }
        }

        public string EMail
        {
            get
            {
                return txtEMail.Text;
            }
        }

        public string Token
        {
            get
            {
                return txtToken.Text;
            }
        }

        public string Password
        {
            get
            {
                return txtPassword.Text;
            }
        }

        public ResetPasswordForm()
        {
            InitializeComponent();
        }

        private void btnReset_Click(object sender, EventArgs e)
        {
            IsResetRequest = true;
            IsResetComplete = false;

            if (string.IsNullOrEmpty(txtUserId.Text) && string.IsNullOrEmpty(txtEMail.Text))
            {
                dxErrorProvider1.SetError(txtUserId, "Please enter a login name or an eMail address");
                dxErrorProvider1.SetError(txtEMail, "Please enter a login name or an eMail address");
            }
            else
            {
                dxErrorProvider1.SetError(txtUserId, "");
                dxErrorProvider1.SetError(txtEMail, "");

                DialogResult = System.Windows.Forms.DialogResult.OK;
                Close();
            }
        }

        private void btnComplete_Click(object sender, EventArgs e)
        {
            IsResetRequest = false;
            IsResetComplete = true;

            if (string.IsNullOrEmpty(txtToken.Text) || txtPassword.Text != txtPasswordRepead.Text)
            {
                if (string.IsNullOrEmpty(txtToken.Text))
                {
                    dxErrorProvider1.SetError(txtToken, "Please enter the provided token from your mail");
                }

                if (txtPassword.Text != txtPasswordRepead.Text)
                {
                    dxErrorProvider1.SetError(txtPasswordRepead, "The given passwords are not equal");
                }
            }
            else
            {
                dxErrorProvider1.SetError(txtToken, "");
                dxErrorProvider1.SetError(txtPasswordRepead, "");

                DialogResult = System.Windows.Forms.DialogResult.OK;
                Close();
            }
        }
    }
}