namespace CABDevExpress
{
    partial class ChangePasswordForm
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            this.layoutControl1 = new DevExpress.XtraLayout.LayoutControl();
            this.layoutControlGroup1 = new DevExpress.XtraLayout.LayoutControlGroup();
            this.txtOldPassword = new DevExpress.XtraEditors.TextEdit();
            this.lciOldPassword = new DevExpress.XtraLayout.LayoutControlItem();
            this.txtNewPassword = new DevExpress.XtraEditors.TextEdit();
            this.lciNewPassword = new DevExpress.XtraLayout.LayoutControlItem();
            this.txtRepeadPassword = new DevExpress.XtraEditors.TextEdit();
            this.lciRepeadPassword = new DevExpress.XtraLayout.LayoutControlItem();
            this.btnCancel = new DevExpress.XtraEditors.SimpleButton();
            this.lciCancelButton = new DevExpress.XtraLayout.LayoutControlItem();
            this.btnOk = new DevExpress.XtraEditors.SimpleButton();
            this.lciOkButton = new DevExpress.XtraLayout.LayoutControlItem();
            this.dxErrorProvider1 = new DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).BeginInit();
            this.layoutControl1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtOldPassword.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOldPassword)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtNewPassword.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciNewPassword)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtRepeadPassword.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciRepeadPassword)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancelButton)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOkButton)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).BeginInit();
            this.SuspendLayout();
            // 
            // layoutControl1
            // 
            this.layoutControl1.Controls.Add(this.btnOk);
            this.layoutControl1.Controls.Add(this.btnCancel);
            this.layoutControl1.Controls.Add(this.txtRepeadPassword);
            this.layoutControl1.Controls.Add(this.txtNewPassword);
            this.layoutControl1.Controls.Add(this.txtOldPassword);
            this.layoutControl1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.layoutControl1.Location = new System.Drawing.Point(0, 0);
            this.layoutControl1.Name = "layoutControl1";
            this.layoutControl1.Root = this.layoutControlGroup1;
            this.layoutControl1.Size = new System.Drawing.Size(292, 118);
            this.layoutControl1.TabIndex = 0;
            this.layoutControl1.Text = "layoutControl1";
            // 
            // layoutControlGroup1
            // 
            this.layoutControlGroup1.CustomizationFormText = "layoutControlGroup1";
            this.layoutControlGroup1.EnableIndentsWithoutBorders = DevExpress.Utils.DefaultBoolean.True;
            this.layoutControlGroup1.GroupBordersVisible = false;
            this.layoutControlGroup1.Items.AddRange(new DevExpress.XtraLayout.BaseLayoutItem[] {
            this.lciOldPassword,
            this.lciNewPassword,
            this.lciRepeadPassword,
            this.lciCancelButton,
            this.lciOkButton});
            this.layoutControlGroup1.Location = new System.Drawing.Point(0, 0);
            this.layoutControlGroup1.Name = "layoutControlGroup1";
            this.layoutControlGroup1.Size = new System.Drawing.Size(292, 118);
            this.layoutControlGroup1.Text = "layoutControlGroup1";
            this.layoutControlGroup1.TextVisible = false;
            // 
            // txtOldPassword
            // 
            this.txtOldPassword.Location = new System.Drawing.Point(100, 12);
            this.txtOldPassword.Name = "txtOldPassword";
            this.txtOldPassword.Properties.PasswordChar = '*';
            this.txtOldPassword.Size = new System.Drawing.Size(180, 20);
            this.txtOldPassword.StyleController = this.layoutControl1;
            this.txtOldPassword.TabIndex = 4;
            // 
            // lciOldPassword
            // 
            this.lciOldPassword.Control = this.txtOldPassword;
            this.lciOldPassword.CustomizationFormText = "Old password";
            this.lciOldPassword.Location = new System.Drawing.Point(0, 0);
            this.lciOldPassword.Name = "lciOldPassword";
            this.lciOldPassword.Size = new System.Drawing.Size(272, 24);
            this.lciOldPassword.Text = "Old password";
            this.lciOldPassword.TextSize = new System.Drawing.Size(84, 13);
            // 
            // txtNewPassword
            // 
            this.txtNewPassword.Location = new System.Drawing.Point(100, 36);
            this.txtNewPassword.Name = "txtNewPassword";
            this.txtNewPassword.Properties.PasswordChar = '*';
            this.txtNewPassword.Size = new System.Drawing.Size(180, 20);
            this.txtNewPassword.StyleController = this.layoutControl1;
            this.txtNewPassword.TabIndex = 5;
            // 
            // lciNewPassword
            // 
            this.lciNewPassword.Control = this.txtNewPassword;
            this.lciNewPassword.CustomizationFormText = "New password";
            this.lciNewPassword.Location = new System.Drawing.Point(0, 24);
            this.lciNewPassword.Name = "lciNewPassword";
            this.lciNewPassword.Size = new System.Drawing.Size(272, 24);
            this.lciNewPassword.Text = "New password";
            this.lciNewPassword.TextSize = new System.Drawing.Size(84, 13);
            // 
            // txtRepeadPassword
            // 
            this.txtRepeadPassword.Location = new System.Drawing.Point(100, 60);
            this.txtRepeadPassword.Name = "txtRepeadPassword";
            this.txtRepeadPassword.Properties.PasswordChar = '*';
            this.txtRepeadPassword.Size = new System.Drawing.Size(180, 20);
            this.txtRepeadPassword.StyleController = this.layoutControl1;
            this.txtRepeadPassword.TabIndex = 6;
            // 
            // lciRepeadPassword
            // 
            this.lciRepeadPassword.Control = this.txtRepeadPassword;
            this.lciRepeadPassword.CustomizationFormText = "Repeat password";
            this.lciRepeadPassword.Location = new System.Drawing.Point(0, 48);
            this.lciRepeadPassword.Name = "lciRepeadPassword";
            this.lciRepeadPassword.Size = new System.Drawing.Size(272, 24);
            this.lciRepeadPassword.Text = "Repeat password";
            this.lciRepeadPassword.TextSize = new System.Drawing.Size(84, 13);
            // 
            // btnCancel
            // 
            this.btnCancel.DialogResult = System.Windows.Forms.DialogResult.Cancel;
            this.btnCancel.Location = new System.Drawing.Point(12, 84);
            this.btnCancel.Name = "btnCancel";
            this.btnCancel.Size = new System.Drawing.Size(132, 22);
            this.btnCancel.StyleController = this.layoutControl1;
            this.btnCancel.TabIndex = 7;
            this.btnCancel.Text = "Cancel";
            // 
            // lciCancelButton
            // 
            this.lciCancelButton.Control = this.btnCancel;
            this.lciCancelButton.CustomizationFormText = "lciCancelButton";
            this.lciCancelButton.Location = new System.Drawing.Point(0, 72);
            this.lciCancelButton.Name = "lciCancelButton";
            this.lciCancelButton.Size = new System.Drawing.Size(136, 26);
            this.lciCancelButton.Text = "lciCancelButton";
            this.lciCancelButton.TextSize = new System.Drawing.Size(0, 0);
            this.lciCancelButton.TextToControlDistance = 0;
            this.lciCancelButton.TextVisible = false;
            // 
            // btnOk
            // 
            this.btnOk.Location = new System.Drawing.Point(148, 84);
            this.btnOk.Name = "btnOk";
            this.btnOk.Size = new System.Drawing.Size(132, 22);
            this.btnOk.StyleController = this.layoutControl1;
            this.btnOk.TabIndex = 8;
            this.btnOk.Text = "Change";
            this.btnOk.Click += new System.EventHandler(this.btnOk_Click);
            // 
            // lciOkButton
            // 
            this.lciOkButton.Control = this.btnOk;
            this.lciOkButton.CustomizationFormText = "lciOkButton";
            this.lciOkButton.Location = new System.Drawing.Point(136, 72);
            this.lciOkButton.Name = "lciOkButton";
            this.lciOkButton.Size = new System.Drawing.Size(136, 26);
            this.lciOkButton.Text = "lciOkButton";
            this.lciOkButton.TextSize = new System.Drawing.Size(0, 0);
            this.lciOkButton.TextToControlDistance = 0;
            this.lciOkButton.TextVisible = false;
            // 
            // dxErrorProvider1
            // 
            this.dxErrorProvider1.ContainerControl = this;
            // 
            // ChangePasswordForm
            // 
            this.AcceptButton = this.btnOk;
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.CancelButton = this.btnCancel;
            this.ClientSize = new System.Drawing.Size(292, 118);
            this.Controls.Add(this.layoutControl1);
            this.Name = "ChangePasswordForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Change password";
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).EndInit();
            this.layoutControl1.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtOldPassword.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOldPassword)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtNewPassword.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciNewPassword)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtRepeadPassword.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciRepeadPassword)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancelButton)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOkButton)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private DevExpress.XtraLayout.LayoutControl layoutControl1;
        private DevExpress.XtraEditors.TextEdit txtRepeadPassword;
        private DevExpress.XtraEditors.TextEdit txtNewPassword;
        private DevExpress.XtraEditors.TextEdit txtOldPassword;
        private DevExpress.XtraLayout.LayoutControlGroup layoutControlGroup1;
        private DevExpress.XtraLayout.LayoutControlItem lciOldPassword;
        private DevExpress.XtraLayout.LayoutControlItem lciNewPassword;
        private DevExpress.XtraLayout.LayoutControlItem lciRepeadPassword;
        private DevExpress.XtraEditors.SimpleButton btnOk;
        private DevExpress.XtraEditors.SimpleButton btnCancel;
        private DevExpress.XtraLayout.LayoutControlItem lciCancelButton;
        private DevExpress.XtraLayout.LayoutControlItem lciOkButton;
        private DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider dxErrorProvider1;
    }
}