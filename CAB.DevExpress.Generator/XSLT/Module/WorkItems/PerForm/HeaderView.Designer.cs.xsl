<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="HeaderView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/>
//===============================================================================
// Microsoft patterns &amp; practices
// CompositeUI Application Block
//===============================================================================
// Copyright (c) Microsoft Corporation.  All rights reserved.
// THIS CODE AND INFORMATION IS PROVIDED "AS IS" WITHOUT WARRANTY
// OF ANY KIND, EITHER EXPRESSED OR IMPLIED, INCLUDING BUT NOT
// LIMITED TO THE IMPLIED WARRANTIES OF MERCHANTABILITY AND
// FITNESS FOR A PARTICULAR PURPOSE.
//===============================================================================

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>HeaderView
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
			int tabIndex = 0;
			int yPosStart = 40;
			int yPos = yPosStart;

			



			this.components = new System.ComponentModel.Container();
			this.lblFirstName = new System.Windows.Forms.Label();
			this.lblLastName = new System.Windows.Forms.Label();
			this.lbl<xsl:value-of select="$FormularName"/>ID = new System.Windows.Forms.Label();
			this.txt<xsl:value-of select="$FormularName"/>ID = new DevExpress.XtraEditors.TextEdit();
			this.txtFirstName = new DevExpress.XtraEditors.TextEdit();
			this.txtLastName = new DevExpress.XtraEditors.TextEdit();
			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			this.SuspendLayout();
			// 
			// lblFirstName
			// 
			this.lblFirstName.AutoSize = true;
			this.lblFirstName.Location = new System.Drawing.Point(3, 35);
			this.lblFirstName.Name = "lblFirstName";
			this.lblFirstName.Size = new System.Drawing.Size(56, 13);
			this.lblFirstName.TabIndex = 0;
			this.lblFirstName.Text = "First Name:";
			// 
			// lblLastName
			// 
			this.lblLastName.AutoSize = true;
			this.lblLastName.Location = new System.Drawing.Point(3, 62);
			this.lblLastName.Name = "lblLastName";
			this.lblLastName.Size = new System.Drawing.Size(57, 13);
			this.lblLastName.TabIndex = 1;
			this.lblLastName.Text = "Last Name:";
			// 
			// lbl<xsl:value-of select="$FormularName"/>ID
			// 
			this.lbl<xsl:value-of select="$FormularName"/>ID.AutoSize = true;
			this.lbl<xsl:value-of select="$FormularName"/>ID.Location = new System.Drawing.Point(3, 9);
			this.lbl<xsl:value-of select="$FormularName"/>ID.Name = "lbl<xsl:value-of select="$FormularName"/>ID";
			this.lbl<xsl:value-of select="$FormularName"/>ID.Size = new System.Drawing.Size(64, 13);
			this.lbl<xsl:value-of select="$FormularName"/>ID.TabIndex = 2;
			this.lbl<xsl:value-of select="$FormularName"/>ID.Text = "<xsl:value-of select="$FormularName"/> ID:";
			// 
			// txt<xsl:value-of select="$FormularName"/>ID
			// 
			this.txt<xsl:value-of select="$FormularName"/>ID.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                  | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="$FormularName"/>ID.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "ID", true));
			this.txt<xsl:value-of select="$FormularName"/>ID.Location = new System.Drawing.Point(73, 6);
			this.txt<xsl:value-of select="$FormularName"/>ID.Name = "txt<xsl:value-of select="$FormularName"/>ID";
			this.txt<xsl:value-of select="$FormularName"/>ID.Properties.ReadOnly = true;
			this.txt<xsl:value-of select="$FormularName"/>ID.Size = new System.Drawing.Size(176, 20);
			this.txt<xsl:value-of select="$FormularName"/>ID.TabIndex = 3;
			// 
			// txtFirstName
			// 
			this.txtFirstName.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txtFirstName.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "FirstName", true));
			this.txtFirstName.Location = new System.Drawing.Point(73, 32);
			this.txtFirstName.Name = "txtFirstName";
			this.txtFirstName.Properties.ReadOnly = true;
			this.txtFirstName.Size = new System.Drawing.Size(176, 20);
			this.txtFirstName.TabIndex = 4;
			// 
			// txtLastName
			// 
			this.txtLastName.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                | System.Windows.Forms.AnchorStyles.Right)));
			this.txtLastName.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "LastName", true));
			this.txtLastName.Location = new System.Drawing.Point(73, 59);
			this.txtLastName.Name = "txtLastName";
			this.txtLastName.Properties.ReadOnly = true;
			this.txtLastName.Size = new System.Drawing.Size(176, 20);
			this.txtLastName.TabIndex = 5;
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
			this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>);
			// 
			// <xsl:value-of select="$FormularName"/>HeaderView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.txtLastName);
			this.Controls.Add(this.txtFirstName);
			this.Controls.Add(this.txt<xsl:value-of select="$FormularName"/>ID);
			this.Controls.Add(this.lbl<xsl:value-of select="$FormularName"/>ID);
			this.Controls.Add(this.lblLastName);
			this.Controls.Add(this.lblFirstName);
			this.Name = "<xsl:value-of select="$FormularName"/>HeaderView";
			this.Size = new System.Drawing.Size(256, 85);
			this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>HeaderView_Load);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();

		}

		#endregion

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:variable name="ViewIn" select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName]/@value"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
<xsl:choose>
	<xsl:when test="@isfk='1'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            //System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:if>




</xsl:for-each>

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">

<xsl:choose>
	<xsl:when test="@isfk='1'">
            System.Windows.Forms.Label <xsl:value-of select="@name"/>Label = new System.Windows.Forms.Label();
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            //private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>

</xsl:if>

</xsl:for-each>
		
		private System.Windows.Forms.Label lbl<xsl:value-of select="$FormularName"/>ID;
		private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="$FormularName"/>ID;
		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
	}
}
</xsl:template>
</xsl:stylesheet>