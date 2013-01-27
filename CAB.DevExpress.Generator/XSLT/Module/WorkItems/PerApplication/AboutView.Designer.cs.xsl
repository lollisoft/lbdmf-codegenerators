<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2013  Lothar Behrens (lothar.behrens@lollisoft.de)

    This library is free software; you can redistribute it and/or
    modify it under the terms of the GNU Lesser General Public
    License as published by the Free Software Foundation; either
    version 2.1 of the License, or (at your option) any later version.

    This library is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
    Lesser General Public License for more details.

    You should have received a copy of the GNU Lesser General Public
    License along with this library; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA


    The author of this work will be reached by e-Mail or paper mail.
    e-Mail: lothar.behrens@lollisoft.de
    p-Mail: Lothar Behrens
            Ginsterweg 4
            
            65760 Eschborn (germany)
-->
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="AboutView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$ApplicationName"/>
{
	partial class About<xsl:value-of select="$ApplicationName"/>View
	{
		/// &lt;summary&gt; 
		/// Required designer variable.
		/// &lt;/summary&gt;
		private System.ComponentModel.IContainer components = null;

		/// &lt;summary&gt; 
		/// Clean up any resources being used.
		/// &lt;/summary&gt;
		/// &lt;param name="disposing"&gt;true if managed resources should be disposed; otherwise, false.&lt;/param&gt;
		protected override void Dispose(bool disposing)
		{
			if (disposing &amp;&amp; (components != null))
			{
				components.Dispose();
			}
			base.Dispose(disposing);
		}

		#region Component Designer generated code

		/// &lt;summary&gt; 
		/// Required method for Designer support - do not modify 
		/// the contents of this method with the code editor.
		/// &lt;/summary&gt;
		private void InitializeComponent()
		{
			this.simpleButton1 = new DevExpress.XtraEditors.SimpleButton();
			this.lblMessage = new DevExpress.XtraEditors.LabelControl();
			this.lbl<xsl:value-of select="$ApplicationName"/> = new DevExpress.XtraEditors.LabelControl();
			this.urlCABDevExpress = new DevExpress.XtraEditors.HyperLinkEdit();
			((System.ComponentModel.ISupportInitialize)(this.urlCABDevExpress.Properties)).BeginInit();
			this.SuspendLayout();
			// 
			// simpleButton1
			// 
			this.simpleButton1.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Bottom | System.Windows.Forms.AnchorStyles.Right)));
			this.simpleButton1.DialogResult = System.Windows.Forms.DialogResult.OK;
			this.simpleButton1.Location = new System.Drawing.Point(242, 95);
			this.simpleButton1.Name = "simpleButton1";
			this.simpleButton1.Size = new System.Drawing.Size(75, 23);
			this.simpleButton1.TabIndex = 0;
			this.simpleButton1.Text = "Close";
			// 
			// lblMessage
			// 
			this.lblMessage.Appearance.Font = new System.Drawing.Font("Microsoft Sans Serif", 9.75F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
			this.lblMessage.Appearance.Options.UseFont = true;
			this.lblMessage.Location = new System.Drawing.Point(12, 11);
			this.lblMessage.Name = "lblMessage";
			this.lblMessage.Size = new System.Drawing.Size(182, 16);
			this.lblMessage.TabIndex = 1;
			this.lblMessage.Text = "CAB DevExpress Extension Kit";
			// 
			// lbl<xsl:value-of select="$ApplicationName"/>
			// 
			this.lbl<xsl:value-of select="$ApplicationName"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                  | System.Windows.Forms.AnchorStyles.Right)));
			this.lbl<xsl:value-of select="$ApplicationName"/>.Appearance.Font = new System.Drawing.Font("Tahoma", 9.75F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
			this.lbl<xsl:value-of select="$ApplicationName"/>.Appearance.Options.UseFont = true;
			this.lbl<xsl:value-of select="$ApplicationName"/>.Location = new System.Drawing.Point(88, 64);
			this.lbl<xsl:value-of select="$ApplicationName"/>.Name = "lbl<xsl:value-of select="$ApplicationName"/>";
			this.lbl<xsl:value-of select="$ApplicationName"/>.Size = new System.Drawing.Size(160, 16);
			this.lbl<xsl:value-of select="$ApplicationName"/>.TabIndex = 2;
			this.lbl<xsl:value-of select="$ApplicationName"/>.Text = "<xsl:value-of select="$ApplicationName"/> Application";
			// 
			// urlCABDevExpress
			// 
			this.urlCABDevExpress.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                     | System.Windows.Forms.AnchorStyles.Right)));
			this.urlCABDevExpress.EditValue = "http://www.codeplex.com/CABDevExpress";
			this.urlCABDevExpress.Location = new System.Drawing.Point(12, 31);
			this.urlCABDevExpress.Name = "urlCABDevExpress";
			this.urlCABDevExpress.Properties.AllowFocused = false;
			this.urlCABDevExpress.Properties.Appearance.BackColor = System.Drawing.Color.Transparent;
			this.urlCABDevExpress.Properties.Appearance.Options.UseBackColor = true;
			this.urlCABDevExpress.Properties.BorderStyle = DevExpress.XtraEditors.Controls.BorderStyles.NoBorder;
			this.urlCABDevExpress.Properties.ReadOnly = true;
			this.urlCABDevExpress.Size = new System.Drawing.Size(307, 18);
			this.urlCABDevExpress.TabIndex = 3;
			// 
			// AboutDialog
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.urlCABDevExpress);
			this.Controls.Add(this.lbl<xsl:value-of select="$ApplicationName"/>);
			this.Controls.Add(this.lblMessage);
			this.Controls.Add(this.simpleButton1);
			this.MinimumSize = new System.Drawing.Size(320, 100);
			this.Name = "AboutDialog";
			this.Size = new System.Drawing.Size(320, 121);
			((System.ComponentModel.ISupportInitialize)(this.urlCABDevExpress.Properties)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();

		}

		#endregion

		private DevExpress.XtraEditors.SimpleButton simpleButton1;
		private DevExpress.XtraEditors.LabelControl lblMessage;
		private DevExpress.XtraEditors.LabelControl lbl<xsl:value-of select="$ApplicationName"/>;
		private DevExpress.XtraEditors.HyperLinkEdit urlCABDevExpress;
	}
}
</xsl:template>
</xsl:stylesheet>