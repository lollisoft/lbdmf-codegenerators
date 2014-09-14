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
    public partial class ChangePasswordForm : DevExpress.XtraEditors.XtraForm
    {
        public string OldPassword
        {
            get
            {
                return txtOldPassword.Text;
            }
        }

        public string NewPassword
        {
            get
            {
                return txtNewPassword.Text;
            }
        }

        public ChangePasswordForm()
        {
            InitializeComponent();
        }

        private void btnOk_Click(object sender, EventArgs e)
        {
            if (txtNewPassword.Text != txtRepeadPassword.Text)
            {
                dxErrorProvider1.SetError(txtRepeadPassword, "Please enter the same password");
            }
            else
            {
                dxErrorProvider1.SetError(txtRepeadPassword, "");
                DialogResult = System.Windows.Forms.DialogResult.OK;
                Close();
            }
        }
    }
}