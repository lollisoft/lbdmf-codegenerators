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

<xsl:template name="SimpleCRUDFormView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:param name="FormularID"/><xsl:param name="FormularName"/><xsl:param name="USE_XPO"/>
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

<xsl:variable name="TableName">
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:if test="position()=1">
<xsl:value-of select="@tablename"/>
</xsl:if>
</xsl:for-each>
</xsl:variable>

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>SimpleCRUDFormView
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
			//int tabIndex = 0;
			//int yPosStart = 40;
			//int yPos = yPosStart;

<!-- Calculating a sum over a for-each loop:
<xsl:variable name="temp" select="sum(preceding-sibling::expense/amount) + amount"/> 
-->			



			this.components = new System.ComponentModel.Container();
			
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			this.lbl<xsl:value-of select="@name"/> = new System.Windows.Forms.Label();
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:when test="@dbtype='Binary'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.MemoEdit();
	</xsl:when>
	<xsl:when test="@dbtype='Bit'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
	</xsl:when>
	<xsl:when test="@dbtype='String'">
			this.txt<xsl:value-of select="@name"/> = new DevExpress.XtraEditors.TextEdit();
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
	</xsl:when>
	<xsl:otherwise>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			this.SuspendLayout();

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:otherwise>
<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			// 
			// lbl<xsl:value-of select="@name"/>
			// 
			this.lbl<xsl:value-of select="@name"/>.AutoSize = true;
			this.lbl<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(5, <xsl:value-of select="(position()-1)*26+6"/>);
			this.lbl<xsl:value-of select="@name"/>.Name = "lbl<xsl:value-of select="@name"/>";
			this.lbl<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 13);
			this.lbl<xsl:value-of select="@name"/>.TabIndex = 0;
			this.lbl<xsl:value-of select="@name"/>.Text = "<xsl:value-of select="@name"/>:";
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:otherwise>
<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='String'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
			// 
			// txtFirstName
			// 
			this.txt<xsl:value-of select="@name"/>.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left)
			                                                                 | System.Windows.Forms.AnchorStyles.Right)));
			this.txt<xsl:value-of select="@name"/>.DataBindings.Add(new System.Windows.Forms.Binding("EditValue", this.<xsl:value-of select="$FormularName"/>BindingSource, "_<xsl:value-of select="@name"/>", true));
			this.txt<xsl:value-of select="@name"/>.Location = new System.Drawing.Point(110, <xsl:value-of select="(position()-1)*26+6"/>);
			this.txt<xsl:value-of select="@name"/>.Name = "txt<xsl:value-of select="@name"/>";
			this.txt<xsl:value-of select="@name"/>.Size = new System.Drawing.Size(100, 20);
			this.txt<xsl:value-of select="@name"/>.TabIndex = <xsl:value-of select="position()"/>;
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
			</xsl:when>
</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
            this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(DevExpress.Xpo.XPCollection&lt;<xsl:value-of select="$ApplicationName"/>Common<xsl:if test="$USE_XPO='yes'">.XPO</xsl:if>.<xsl:value-of select="$TableName"/>&gt;);
			// 
			// <xsl:value-of select="$FormularName"/>SimpleCRUDFormView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:otherwise>
		<xsl:choose>
	<xsl:when test="@dbtype='Binary'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Bit'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='PhoneNumber'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Float'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='Integer'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='String'">
			this.Controls.Add(this.lbl<xsl:value-of select="@name"/>);
			this.Controls.Add(this.txt<xsl:value-of select="@name"/>);
	</xsl:when>
	<xsl:when test="@dbtype='richtext'">
	</xsl:when>
	<xsl:otherwise>
	</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>
			this.Name = "<xsl:value-of select="$FormularName"/>SimpleCRUDFormView";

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
			
			this.Size = new System.Drawing.Size(215, <xsl:if test="$fields=''">200</xsl:if><xsl:value-of select="$fields"/>);
			
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();
		}

		#endregion

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:variable name="ViewIn" select="//lbDMF/formularparameter/parameter[@formularid=$FormularID][@name=$FieldName]/@value"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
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
            System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //System.Windows.Forms.Label lbl<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>

<xsl:choose>
	<xsl:when test="@isfk='1'">
            System.Windows.Forms.Label <xsl:value-of select="@name"/>Label = new System.Windows.Forms.Label();
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
    </xsl:when>
	<xsl:when test="//lbDMF/columntypes/columntype[@name=$FieldName][@tablename=$TableName][@specialcolumn='1']">
		// Special column <xsl:value-of select="@name"/>
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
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
            private DevExpress.XtraEditors.MemoEdit txt<xsl:value-of select="@name"/>;
			</xsl:when>
			<xsl:otherwise>
			// Unknown typ <xsl:value-of select="@dbtype"/>
            //private DevExpress.XtraEditors.TextEdit txt<xsl:value-of select="@name"/>;
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>

</xsl:for-each>
		
		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
	}
}
</xsl:template>
</xsl:stylesheet>