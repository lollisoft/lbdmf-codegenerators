namespace CABDevExpress
{
    partial class ResetPasswordForm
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
            this.btnComplete = new DevExpress.XtraEditors.SimpleButton();
            this.btnCancelCR = new DevExpress.XtraEditors.SimpleButton();
            this.txtPasswordRepead = new DevExpress.XtraEditors.TextEdit();
            this.txtPassword = new DevExpress.XtraEditors.TextEdit();
            this.txtToken = new DevExpress.XtraEditors.TextEdit();
            this.btnReset = new DevExpress.XtraEditors.SimpleButton();
            this.txtUserId = new DevExpress.XtraEditors.TextEdit();
            this.txtEMail = new DevExpress.XtraEditors.TextEdit();
            this.layoutControlGroup1 = new DevExpress.XtraLayout.LayoutControlGroup();
            this.lciUserId = new DevExpress.XtraLayout.LayoutControlItem();
            this.lciRequestResetEMail = new DevExpress.XtraLayout.LayoutControlItem();
            this.layoutControlItem2 = new DevExpress.XtraLayout.LayoutControlItem();
            this.lciToken = new DevExpress.XtraLayout.LayoutControlItem();
            this.lciPassword = new DevExpress.XtraLayout.LayoutControlItem();
            this.layoutControlItem3 = new DevExpress.XtraLayout.LayoutControlItem();
            this.lciCompleteCR = new DevExpress.XtraLayout.LayoutControlItem();
            this.lciCancelCR = new DevExpress.XtraLayout.LayoutControlItem();
            this.dxErrorProvider1 = new DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).BeginInit();
            this.layoutControl1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.txtPasswordRepead.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtPassword.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtToken.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtUserId.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtEMail.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciUserId)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciRequestResetEMail)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciToken)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciPassword)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCompleteCR)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancelCR)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).BeginInit();
            this.SuspendLayout();
            // 
            // layoutControl1
            // 
            this.layoutControl1.Controls.Add(this.btnComplete);
            this.layoutControl1.Controls.Add(this.btnCancelCR);
            this.layoutControl1.Controls.Add(this.txtPasswordRepead);
            this.layoutControl1.Controls.Add(this.txtPassword);
            this.layoutControl1.Controls.Add(this.txtToken);
            this.layoutControl1.Controls.Add(this.btnReset);
            this.layoutControl1.Controls.Add(this.txtUserId);
            this.layoutControl1.Controls.Add(this.txtEMail);
            this.layoutControl1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.layoutControl1.Location = new System.Drawing.Point(0, 0);
            this.layoutControl1.Name = "layoutControl1";
            this.layoutControl1.OptionsCustomizationForm.DesignTimeCustomizationFormPositionAndSize = new System.Drawing.Rectangle(748, 181, 250, 350);
            this.layoutControl1.Root = this.layoutControlGroup1;
            this.layoutControl1.Size = new System.Drawing.Size(284, 192);
            this.layoutControl1.TabIndex = 0;
            this.layoutControl1.Text = "layoutControl1";
            // 
            // btnComplete
            // 
            this.btnComplete.Location = new System.Drawing.Point(144, 158);
            this.btnComplete.Name = "btnComplete";
            this.btnComplete.Size = new System.Drawing.Size(128, 22);
            this.btnComplete.StyleController = this.layoutControl1;
            this.btnComplete.TabIndex = 12;
            this.btnComplete.Text = "Complete";
            this.btnComplete.Click += new System.EventHandler(this.btnComplete_Click);
            // 
            // btnCancelCR
            // 
            this.btnCancelCR.DialogResult = System.Windows.Forms.DialogResult.Cancel;
            this.btnCancelCR.Location = new System.Drawing.Point(12, 158);
            this.btnCancelCR.Name = "btnCancelCR";
            this.btnCancelCR.Size = new System.Drawing.Size(128, 22);
            this.btnCancelCR.StyleController = this.layoutControl1;
            this.btnCancelCR.TabIndex = 11;
            this.btnCancelCR.Text = "Cancel";
            // 
            // txtPasswordRepead
            // 
            this.txtPasswordRepead.Location = new System.Drawing.Point(99, 134);
            this.txtPasswordRepead.Name = "txtPasswordRepead";
            this.txtPasswordRepead.Size = new System.Drawing.Size(173, 20);
            this.txtPasswordRepead.StyleController = this.layoutControl1;
            this.txtPasswordRepead.TabIndex = 10;
            // 
            // txtPassword
            // 
            this.txtPassword.Location = new System.Drawing.Point(99, 110);
            this.txtPassword.Name = "txtPassword";
            this.txtPassword.Size = new System.Drawing.Size(173, 20);
            this.txtPassword.StyleController = this.layoutControl1;
            this.txtPassword.TabIndex = 9;
            // 
            // txtToken
            // 
            this.txtToken.Location = new System.Drawing.Point(99, 86);
            this.txtToken.Name = "txtToken";
            this.txtToken.Size = new System.Drawing.Size(173, 20);
            this.txtToken.StyleController = this.layoutControl1;
            this.txtToken.TabIndex = 8;
            // 
            // btnReset
            // 
            this.btnReset.Location = new System.Drawing.Point(12, 60);
            this.btnReset.Name = "btnReset";
            this.btnReset.Size = new System.Drawing.Size(260, 22);
            this.btnReset.StyleController = this.layoutControl1;
            this.btnReset.TabIndex = 7;
            this.btnReset.Text = "Reset";
            this.btnReset.Click += new System.EventHandler(this.btnReset_Click);
            // 
            // txtUserId
            // 
            this.txtUserId.Location = new System.Drawing.Point(99, 12);
            this.txtUserId.Name = "txtUserId";
            this.txtUserId.Size = new System.Drawing.Size(173, 20);
            this.txtUserId.StyleController = this.layoutControl1;
            this.txtUserId.TabIndex = 5;
            // 
            // txtEMail
            // 
            this.txtEMail.Location = new System.Drawing.Point(99, 36);
            this.txtEMail.Name = "txtEMail";
            this.txtEMail.Size = new System.Drawing.Size(173, 20);
            this.txtEMail.StyleController = this.layoutControl1;
            this.txtEMail.TabIndex = 4;
            // 
            // layoutControlGroup1
            // 
            this.layoutControlGroup1.CustomizationFormText = "layoutControlGroup1";
            this.layoutControlGroup1.EnableIndentsWithoutBorders = DevExpress.Utils.DefaultBoolean.True;
            this.layoutControlGroup1.GroupBordersVisible = false;
            this.layoutControlGroup1.Items.AddRange(new DevExpress.XtraLayout.BaseLayoutItem[] {
            this.lciUserId,
            this.lciRequestResetEMail,
            this.layoutControlItem2,
            this.lciToken,
            this.lciPassword,
            this.layoutControlItem3,
            this.lciCompleteCR,
            this.lciCancelCR});
            this.layoutControlGroup1.Location = new System.Drawing.Point(0, 0);
            this.layoutControlGroup1.Name = "layoutControlGroup1";
            this.layoutControlGroup1.Size = new System.Drawing.Size(284, 192);
            this.layoutControlGroup1.Text = "layoutControlGroup1";
            this.layoutControlGroup1.TextVisible = false;
            // 
            // lciUserId
            // 
            this.lciUserId.Control = this.txtUserId;
            this.lciUserId.CustomizationFormText = "Login name";
            this.lciUserId.Location = new System.Drawing.Point(0, 0);
            this.lciUserId.Name = "lciUserId";
            this.lciUserId.Size = new System.Drawing.Size(264, 24);
            this.lciUserId.Text = "Login name";
            this.lciUserId.TextSize = new System.Drawing.Size(84, 13);
            // 
            // lciRequestResetEMail
            // 
            this.lciRequestResetEMail.Control = this.txtEMail;
            this.lciRequestResetEMail.CustomizationFormText = "EMail";
            this.lciRequestResetEMail.Location = new System.Drawing.Point(0, 24);
            this.lciRequestResetEMail.Name = "lciRequestResetEMail";
            this.lciRequestResetEMail.Size = new System.Drawing.Size(264, 24);
            this.lciRequestResetEMail.Text = "EMail";
            this.lciRequestResetEMail.TextSize = new System.Drawing.Size(84, 13);
            // 
            // layoutControlItem2
            // 
            this.layoutControlItem2.Control = this.btnReset;
            this.layoutControlItem2.CustomizationFormText = "layoutControlItem2";
            this.layoutControlItem2.Location = new System.Drawing.Point(0, 48);
            this.layoutControlItem2.Name = "layoutControlItem2";
            this.layoutControlItem2.Size = new System.Drawing.Size(264, 26);
            this.layoutControlItem2.Text = "layoutControlItem2";
            this.layoutControlItem2.TextSize = new System.Drawing.Size(0, 0);
            this.layoutControlItem2.TextToControlDistance = 0;
            this.layoutControlItem2.TextVisible = false;
            // 
            // lciToken
            // 
            this.lciToken.Control = this.txtToken;
            this.lciToken.CustomizationFormText = "Token";
            this.lciToken.Location = new System.Drawing.Point(0, 74);
            this.lciToken.Name = "lciToken";
            this.lciToken.Size = new System.Drawing.Size(264, 24);
            this.lciToken.Text = "Token";
            this.lciToken.TextSize = new System.Drawing.Size(84, 13);
            // 
            // lciPassword
            // 
            this.lciPassword.Control = this.txtPassword;
            this.lciPassword.CustomizationFormText = "Password";
            this.lciPassword.Location = new System.Drawing.Point(0, 98);
            this.lciPassword.Name = "lciPassword";
            this.lciPassword.Size = new System.Drawing.Size(264, 24);
            this.lciPassword.Text = "Password";
            this.lciPassword.TextSize = new System.Drawing.Size(84, 13);
            // 
            // layoutControlItem3
            // 
            this.layoutControlItem3.Control = this.txtPasswordRepead;
            this.layoutControlItem3.CustomizationFormText = "Repeat password";
            this.layoutControlItem3.Location = new System.Drawing.Point(0, 122);
            this.layoutControlItem3.Name = "layoutControlItem3";
            this.layoutControlItem3.Size = new System.Drawing.Size(264, 24);
            this.layoutControlItem3.Text = "Repeat password";
            this.layoutControlItem3.TextSize = new System.Drawing.Size(84, 13);
            // 
            // lciCompleteCR
            // 
            this.lciCompleteCR.Control = this.btnComplete;
            this.lciCompleteCR.CustomizationFormText = "lciCompleteCR";
            this.lciCompleteCR.Location = new System.Drawing.Point(132, 146);
            this.lciCompleteCR.Name = "lciCompleteCR";
            this.lciCompleteCR.Size = new System.Drawing.Size(132, 26);
            this.lciCompleteCR.Text = "lciCompleteCR";
            this.lciCompleteCR.TextSize = new System.Drawing.Size(0, 0);
            this.lciCompleteCR.TextToControlDistance = 0;
            this.lciCompleteCR.TextVisible = false;
            // 
            // lciCancelCR
            // 
            this.lciCancelCR.Control = this.btnCancelCR;
            this.lciCancelCR.CustomizationFormText = "lciCancelCR";
            this.lciCancelCR.Location = new System.Drawing.Point(0, 146);
            this.lciCancelCR.Name = "lciCancelCR";
            this.lciCancelCR.Size = new System.Drawing.Size(132, 26);
            this.lciCancelCR.Text = "lciCancelCR";
            this.lciCancelCR.TextSize = new System.Drawing.Size(0, 0);
            this.lciCancelCR.TextToControlDistance = 0;
            this.lciCancelCR.TextVisible = false;
            // 
            // dxErrorProvider1
            // 
            this.dxErrorProvider1.ContainerControl = this;
            // 
            // ResetPasswordForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.CancelButton = this.btnCancelCR;
            this.ClientSize = new System.Drawing.Size(284, 192);
            this.Controls.Add(this.layoutControl1);
            this.Name = "ResetPasswordForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Reset Password";
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).EndInit();
            this.layoutControl1.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.txtPasswordRepead.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtPassword.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtToken.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtUserId.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtEMail.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciUserId)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciRequestResetEMail)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciToken)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciPassword)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlItem3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCompleteCR)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancelCR)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private DevExpress.XtraLayout.LayoutControl layoutControl1;
        private DevExpress.XtraLayout.LayoutControlGroup layoutControlGroup1;
        private DevExpress.XtraEditors.SimpleButton btnComplete;
        private DevExpress.XtraEditors.SimpleButton btnCancelCR;
        private DevExpress.XtraEditors.TextEdit txtPasswordRepead;
        private DevExpress.XtraEditors.TextEdit txtPassword;
        private DevExpress.XtraEditors.TextEdit txtToken;
        private DevExpress.XtraEditors.SimpleButton btnReset;
        private DevExpress.XtraEditors.TextEdit txtUserId;
        private DevExpress.XtraEditors.TextEdit txtEMail;
        private DevExpress.XtraLayout.LayoutControlItem lciToken;
        private DevExpress.XtraLayout.LayoutControlItem lciPassword;
        private DevExpress.XtraLayout.LayoutControlItem layoutControlItem3;
        private DevExpress.XtraLayout.LayoutControlItem lciCancelCR;
        private DevExpress.XtraLayout.LayoutControlItem lciCompleteCR;
        private DevExpress.XtraLayout.LayoutControlItem lciRequestResetEMail;
        private DevExpress.XtraLayout.LayoutControlItem lciUserId;
        private DevExpress.XtraLayout.LayoutControlItem layoutControlItem2;
        private DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider dxErrorProvider1;
    }
}