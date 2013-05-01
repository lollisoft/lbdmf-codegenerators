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

<!-- Calculating a sum over a for-each loop:
<xsl:variable name="temp" select="sum(preceding-sibling::expense/amount) + amount"/> 
-->			



			this.components = new System.ComponentModel.Container();
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
</xsl:if>

</xsl:for-each>
			this.lbl<xsl:value-of select="$FormularName"/>ID = new System.Windows.Forms.Label();
			this.txt<xsl:value-of select="$FormularName"/>ID = new DevExpress.XtraEditors.TextEdit();

		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
</xsl:if>

</xsl:for-each>

			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			this.SuspendLayout();
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(3, <xsl:value-of select="position()*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(56, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
</xsl:if>

</xsl:for-each>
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
			this.txt<xsl:value-of select="$FormularName"/>ID.TabIndex = 0;
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(73, <xsl:value-of select="position()*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Properties.ReadOnly = true;
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(176, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
</xsl:if>

</xsl:for-each>
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>
			this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$TableName"/>);
			// 
			// <xsl:value-of select="$FormularName"/>HeaderView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.txt<xsl:value-of select="$FormularName"/>ID);
			this.Controls.Add(this.lbl<xsl:value-of select="$FormularName"/>ID);
		<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:if test="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName][@value='header_group']">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
</xsl:if>

</xsl:for-each>
			this.Name = "<xsl:value-of select="$FormularName"/>HeaderView";

<!-- Count the fields to calculate the height of the form 26 = field height, 6 = offset from 0 to first field, 1 = one pixel -->
<xsl:variable name="fields">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:if test="position()=last()">
<xsl:value-of select="last()*26+6+1"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>			
			
			this.Size = new System.Drawing.Size(256, <xsl:value-of select="$fields"/>);
			// Not calculated
			//this.Size = new System.Drawing.Size(256, 85);

			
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