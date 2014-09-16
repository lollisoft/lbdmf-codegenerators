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
    public partial class RequestAccountForm : DevExpress.XtraEditors.XtraForm
    {
        public string UserId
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

        public RequestAccountForm()
        {
            InitializeComponent();
        }

        private void btnOk_Click(object sender, EventArgs e)
        {
            if (txtEMail.Text != txtRepeatEMail.Text || string.IsNullOrEmpty(txtEMail.Text))
            {
                if (txtEMail.Text != txtRepeatEMail.Text)
                {
                    dxErrorProvider1.SetError(txtRepeatEMail, "Repeated eMail address is not equal to first eMail");
                }
                if (string.IsNullOrEmpty(txtEMail.Text))
                {
                    dxErrorProvider1.SetError(txtEMail, "Entered eMail is empty");
                }
            }
            else
            {
                DialogResult = DialogResult.OK;
                Close();
            }
        }
    }
}