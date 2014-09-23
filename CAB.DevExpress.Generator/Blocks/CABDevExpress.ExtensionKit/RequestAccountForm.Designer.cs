namespace CABDevExpress
{
    partial class RequestAccountForm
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
            this.txtUserId = new DevExpress.XtraEditors.TextEdit();
            this.lciUserId = new DevExpress.XtraLayout.LayoutControlItem();
            this.txtEMail = new DevExpress.XtraEditors.TextEdit();
            this.lciEMail = new DevExpress.XtraLayout.LayoutControlItem();
            this.txtRepeatEMail = new DevExpress.XtraEditors.TextEdit();
            this.lciERepeatMail = new DevExpress.XtraLayout.LayoutControlItem();
            this.btnCancel = new DevExpress.XtraEditors.SimpleButton();
            this.lciCancel = new DevExpress.XtraLayout.LayoutControlItem();
            this.btnOk = new DevExpress.XtraEditors.SimpleButton();
            this.lciOk = new DevExpress.XtraLayout.LayoutControlItem();
            this.dxErrorProvider1 = new DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider(this.components);
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).BeginInit();
            this.layoutControl1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtUserId.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciUserId)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtEMail.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciEMail)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtRepeatEMail.Properties)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciERepeatMail)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancel)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOk)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).BeginInit();
            this.SuspendLayout();
            // 
            // layoutControl1
            // 
            this.layoutControl1.Controls.Add(this.btnOk);
            this.layoutControl1.Controls.Add(this.btnCancel);
            this.layoutControl1.Controls.Add(this.txtRepeatEMail);
            this.layoutControl1.Controls.Add(this.txtEMail);
            this.layoutControl1.Controls.Add(this.txtUserId);
            this.layoutControl1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.layoutControl1.Location = new System.Drawing.Point(0, 0);
            this.layoutControl1.Name = "layoutControl1";
            this.layoutControl1.Root = this.layoutControlGroup1;
            this.layoutControl1.Size = new System.Drawing.Size(284, 118);
            this.layoutControl1.TabIndex = 0;
            this.layoutControl1.Text = "layoutControl1";
            // 
            // layoutControlGroup1
            // 
            this.layoutControlGroup1.CustomizationFormText = "layoutControlGroup1";
            this.layoutControlGroup1.EnableIndentsWithoutBorders = DevExpress.Utils.DefaultBoolean.True;
            this.layoutControlGroup1.GroupBordersVisible = false;
            this.layoutControlGroup1.Items.AddRange(new DevExpress.XtraLayout.BaseLayoutItem[] {
            this.lciUserId,
            this.lciEMail,
            this.lciERepeatMail,
            this.lciCancel,
            this.lciOk});
            this.layoutControlGroup1.Location = new System.Drawing.Point(0, 0);
            this.layoutControlGroup1.Name = "layoutControlGroup1";
            this.layoutControlGroup1.Size = new System.Drawing.Size(284, 118);
            this.layoutControlGroup1.Text = "layoutControlGroup1";
            this.layoutControlGroup1.TextVisible = false;
            // 
            // txtUserId
            // 
            this.txtUserId.Location = new System.Drawing.Point(78, 12);
            this.txtUserId.Name = "txtUserId";
            this.txtUserId.Size = new System.Drawing.Size(194, 20);
            this.txtUserId.StyleController = this.layoutControl1;
            this.txtUserId.TabIndex = 4;
            // 
            // lciUserId
            // 
            this.lciUserId.Control = this.txtUserId;
            this.lciUserId.CustomizationFormText = "Login name";
            this.lciUserId.Location = new System.Drawing.Point(0, 0);
            this.lciUserId.Name = "lciUserId";
            this.lciUserId.Size = new System.Drawing.Size(264, 24);
            this.lciUserId.Text = "Login name";
            this.lciUserId.TextSize = new System.Drawing.Size(62, 13);
            // 
            // txtEMail
            // 
            this.txtEMail.Location = new System.Drawing.Point(78, 36);
            this.txtEMail.Name = "txtEMail";
            this.txtEMail.Size = new System.Drawing.Size(194, 20);
            this.txtEMail.StyleController = this.layoutControl1;
            this.txtEMail.TabIndex = 5;
            // 
            // lciEMail
            // 
            this.lciEMail.Control = this.txtEMail;
            this.lciEMail.CustomizationFormText = "eMail";
            this.lciEMail.Location = new System.Drawing.Point(0, 24);
            this.lciEMail.Name = "lciEMail";
            this.lciEMail.Size = new System.Drawing.Size(264, 24);
            this.lciEMail.Text = "eMail";
            this.lciEMail.TextSize = new System.Drawing.Size(62, 13);
            // 
            // txtRepeatEMail
            // 
            this.txtRepeatEMail.Location = new System.Drawing.Point(78, 60);
            this.txtRepeatEMail.Name = "txtRepeatEMail";
            this.txtRepeatEMail.Size = new System.Drawing.Size(194, 20);
            this.txtRepeatEMail.StyleController = this.layoutControl1;
            this.txtRepeatEMail.TabIndex = 6;
            // 
            // lciERepeatMail
            // 
            this.lciERepeatMail.Control = this.txtRepeatEMail;
            this.lciERepeatMail.CustomizationFormText = "Repeat eMail";
            this.lciERepeatMail.Location = new System.Drawing.Point(0, 48);
            this.lciERepeatMail.Name = "lciERepeatMail";
            this.lciERepeatMail.Size = new System.Drawing.Size(264, 24);
            this.lciERepeatMail.Text = "Repeat eMail";
            this.lciERepeatMail.TextSize = new System.Drawing.Size(62, 13);
            // 
            // btnCancel
            // 
            this.btnCancel.DialogResult = System.Windows.Forms.DialogResult.Cancel;
            this.btnCancel.Location = new System.Drawing.Point(12, 84);
            this.btnCancel.Name = "btnCancel";
            this.btnCancel.Size = new System.Drawing.Size(128, 22);
            this.btnCancel.StyleController = this.layoutControl1;
            this.btnCancel.TabIndex = 7;
            this.btnCancel.Text = "Cancel";
            // 
            // lciCancel
            // 
            this.lciCancel.Control = this.btnCancel;
            this.lciCancel.CustomizationFormText = "lciCancel";
            this.lciCancel.Location = new System.Drawing.Point(0, 72);
            this.lciCancel.Name = "lciCancel";
            this.lciCancel.Size = new System.Drawing.Size(132, 26);
            this.lciCancel.Text = "lciCancel";
            this.lciCancel.TextSize = new System.Drawing.Size(0, 0);
            this.lciCancel.TextToControlDistance = 0;
            this.lciCancel.TextVisible = false;
            // 
            // btnOk
            // 
            this.btnOk.Location = new System.Drawing.Point(144, 84);
            this.btnOk.Name = "btnOk";
            this.btnOk.Size = new System.Drawing.Size(128, 22);
            this.btnOk.StyleController = this.layoutControl1;
            this.btnOk.TabIndex = 8;
            this.btnOk.Text = "Request";
            this.btnOk.Click += new System.EventHandler(this.btnOk_Click);
            // 
            // lciOk
            // 
            this.lciOk.Control = this.btnOk;
            this.lciOk.CustomizationFormText = "lciOk";
            this.lciOk.Location = new System.Drawing.Point(132, 72);
            this.lciOk.Name = "lciOk";
            this.lciOk.Size = new System.Drawing.Size(132, 26);
            this.lciOk.Text = "lciOk";
            this.lciOk.TextSize = new System.Drawing.Size(0, 0);
            this.lciOk.TextToControlDistance = 0;
            this.lciOk.TextVisible = false;
            // 
            // dxErrorProvider1
            // 
            this.dxErrorProvider1.ContainerControl = this;
            // 
            // RequestAccount
            // 
            this.AcceptButton = this.btnOk;
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.CancelButton = this.btnCancel;
            this.ClientSize = new System.Drawing.Size(284, 118);
            this.Controls.Add(this.layoutControl1);
            this.Name = "RequestAccount";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Request Account";
            ((System.ComponentModel.ISupportInitialize)(this.layoutControl1)).EndInit();
            this.layoutControl1.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.layoutControlGroup1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtUserId.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciUserId)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtEMail.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciEMail)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.txtRepeatEMail.Properties)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciERepeatMail)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciCancel)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.lciOk)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.dxErrorProvider1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private DevExpress.XtraLayout.LayoutControl layoutControl1;
        private DevExpress.XtraLayout.LayoutControlGroup layoutControlGroup1;
        private DevExpress.XtraEditors.SimpleButton btnOk;
        private DevExpress.XtraEditors.SimpleButton btnCancel;
        private DevExpress.XtraEditors.TextEdit txtRepeatEMail;
        private DevExpress.XtraEditors.TextEdit txtEMail;
        private DevExpress.XtraEditors.TextEdit txtUserId;
        private DevExpress.XtraLayout.LayoutControlItem lciUserId;
        private DevExpress.XtraLayout.LayoutControlItem lciEMail;
        private DevExpress.XtraLayout.LayoutControlItem lciERepeatMail;
        private DevExpress.XtraLayout.LayoutControlItem lciCancel;
        private DevExpress.XtraLayout.LayoutControlItem lciOk;
        private DevExpress.XtraEditors.DXErrorProvider.DXErrorProvider dxErrorProvider1;
    }
}