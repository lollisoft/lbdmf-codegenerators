<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../../../exsl.xsl"/>

<xsl:template name="PerFormGridView.Designer.cs">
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

//using <xsl:value-of select="$FormularName"/>=<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>;

namespace <xsl:value-of select="$ApplicationName"/>Module.WorkItems.<xsl:value-of select="$FormularName"/>
{
	partial class <xsl:value-of select="$FormularName"/>PerFormGridView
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
			this.components = new System.ComponentModel.Container();
			this.<xsl:value-of select="$FormularName"/>BindingSource = new System.Windows.Forms.BindingSource(this.components);
			this.grid<xsl:value-of select="$FormularName"/> = new DevExpress.XtraGrid.GridControl();
			this.grid<xsl:value-of select="$FormularName"/>View = new DevExpress.XtraGrid.Views.Grid.GridView();
			
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
            this.gridColumn<xsl:value-of select="@name"/> = new DevExpress.XtraGrid.Columns.GridColumn();
</xsl:for-each>

			
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).BeginInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).BeginInit();
			this.SuspendLayout();
			// 
			// <xsl:value-of select="$FormularName"/>BindingSource
			// 
			this.<xsl:value-of select="$FormularName"/>BindingSource.DataSource = typeof(<xsl:value-of select="$ApplicationName"/>Common.<xsl:value-of select="$FormularName"/>);
			// 
			// grid<xsl:value-of select="$FormularName"/>
			// 
			this.grid<xsl:value-of select="$FormularName"/>.Dock = System.Windows.Forms.DockStyle.Fill;
			this.grid<xsl:value-of select="$FormularName"/>.EmbeddedNavigator.Name = "";
			this.grid<xsl:value-of select="$FormularName"/>.Location = new System.Drawing.Point(0, 0);
			this.grid<xsl:value-of select="$FormularName"/>.MainView = this.grid<xsl:value-of select="$FormularName"/>View;
			this.grid<xsl:value-of select="$FormularName"/>.Name = "grid<xsl:value-of select="$FormularName"/>";
			this.grid<xsl:value-of select="$FormularName"/>.Size = new System.Drawing.Size(445, 271);
			this.grid<xsl:value-of select="$FormularName"/>.TabIndex = 2;
			this.grid<xsl:value-of select="$FormularName"/>.ViewCollection.AddRange(new DevExpress.XtraGrid.Views.Base.BaseView[] {
			                                                                                        	this.grid<xsl:value-of select="$FormularName"/>View});
			// 
			// grid<xsl:value-of select="$FormularName"/>View
			// 

            this.grid<xsl:value-of select="$FormularName"/>View.Columns.AddRange(new DevExpress.XtraGrid.Columns.GridColumn[] {<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
this.gridColumn<xsl:value-of select="$FieldName"/><xsl:if test="position()!=last()">,</xsl:if></xsl:for-each>
});

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
            // 
            // gridColumn<xsl:value-of select="$FieldName"/>
            // 
            this.gridColumn<xsl:value-of select="$FieldName"/>.Caption = "<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Name = "gridColumn<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.FieldName = "_<xsl:value-of select="$FieldName"/>";
            this.gridColumn<xsl:value-of select="$FieldName"/>.Visible = true;
            this.gridColumn<xsl:value-of select="$FieldName"/>.VisibleIndex = <xsl:value-of select="position()-1"/>;
</xsl:for-each>

			
			this.grid<xsl:value-of select="$FormularName"/>View.GridControl = this.grid<xsl:value-of select="$FormularName"/>;
			this.grid<xsl:value-of select="$FormularName"/>View.Name = "grid<xsl:value-of select="$FormularName"/>View";
			this.grid<xsl:value-of select="$FormularName"/>View.OptionsSelection.EnableAppearanceFocusedCell = false;
			// 
			// <xsl:value-of select="$FormularName"/>PerFormGridView
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.Controls.Add(this.grid<xsl:value-of select="$FormularName"/>);
			this.Name = "<xsl:value-of select="$FormularName"/>PerFormGridView";
			this.Size = new System.Drawing.Size(445, 271);
			this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>sView_Load);
			((System.ComponentModel.ISupportInitialize)(this.<xsl:value-of select="$FormularName"/>BindingSource)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>)).EndInit();
			((System.ComponentModel.ISupportInitialize)(this.grid<xsl:value-of select="$FormularName"/>View)).EndInit();
			this.ResumeLayout(false);

		}

		#endregion

		private System.Windows.Forms.BindingSource <xsl:value-of select="$FormularName"/>BindingSource;
		private DevExpress.XtraGrid.GridControl grid<xsl:value-of select="$FormularName"/>;
		private DevExpress.XtraGrid.Views.Grid.GridView grid<xsl:value-of select="$FormularName"/>View;

<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
        private DevExpress.XtraGrid.Columns.GridColumn gridColumn<xsl:value-of select="$FieldName"/>;
</xsl:for-each>


	}
}
</xsl:template>
</xsl:stylesheet>