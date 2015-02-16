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
<xsl:import href="../../exsl.xsl"/>

<xsl:template name="EntityPerFormGridView.Designer.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/><xsl:param name="FormularName"/><xsl:param name="FormularID"/>namespace <xsl:value-of select="$ApplicationName"/>.Module.Views
{
    partial class <xsl:value-of select="$FormularName"/>PerFormGridView
    {
        /// &lt;summary&gt; 
        /// Erforderliche Designervariable.
        /// &lt;/summary&gt;
        private System.ComponentModel.IContainer components = null;

        /// &lt;summary&gt; 
        /// Verwendete Ressourcen bereinigen.
        /// &lt;/summary&gt;
        /// &lt;param name="disposing"&gt;True, wenn verwaltete Ressourcen gelöscht werden sollen; andernfalls False.&lt;/param&gt;
        protected override void Dispose(bool disposing)
        {
            if (disposing &amp;&amp; (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Vom Komponenten-Designer generierter Code

        /// &lt;summary&gt; 
        /// Erforderliche Methode für die Designerunterstützung. 
        /// Der Inhalt der Methode darf nicht mit dem Code-Editor geändert werden.
        /// &lt;/summary&gt;
        private void InitializeComponent()
        {
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Generate columns for the lookup grid based on the fktable column as filter for all formularfields entries. If found, they are used.-->			

<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
</xsl:choose>
</xsl:for-each>

	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor gridColumnDescriptor<xsl:value-of select="@name"/> = new Syncfusion.Windows.Forms.Grid.Grouping.GridColumnDescriptor();
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

            this.gridGroupingControl1 = new Syncfusion.Windows.Forms.Grid.Grouping.GridGroupingControl();
            ((System.ComponentModel.ISupportInitialize)(this.gridGroupingControl1)).BeginInit();
            this.SuspendLayout();
            // 
            // gridGroupingControl1
            // 
            this.gridGroupingControl1.AutoPopulateRelations = false;
            this.gridGroupingControl1.BackColor = System.Drawing.SystemColors.Window;
            this.gridGroupingControl1.Dock = System.Windows.Forms.DockStyle.Fill;
            this.gridGroupingControl1.FreezeCaption = false;
            this.gridGroupingControl1.Location = new System.Drawing.Point(0, 0);
            this.gridGroupingControl1.Name = "gridGroupingControl1";
            this.gridGroupingControl1.Size = new System.Drawing.Size(540, 244);
            this.gridGroupingControl1.TabIndex = 0;
<xsl:for-each select="//lbDMF/formularfields/formular[@formularid=$FormularID]">
<xsl:variable name="FieldName" select="@name"/> 
<xsl:variable name="TableName" select="@tablename"/>
<xsl:choose>
	<xsl:when test="@isfk='1'">
<!-- Generate columns for the lookup grid based on the fktable column as filter for all formularfields entries. If found, they are used.-->			

<xsl:variable name="FKTable" select="@fktable"/>
<xsl:variable name="FKColumn" select="@name"/>
<xsl:for-each select="//lbDMF/formularfields/formular[@tablename=$FKTable]">
<xsl:choose>
	<xsl:when test="@isfk='1'">
	</xsl:when>
</xsl:choose>
</xsl:for-each>

	</xsl:when>
	<xsl:otherwise>
		<xsl:choose>
			<xsl:when test="@dbtype='Bit'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Float'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Integer'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='String'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='PhoneNumber'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='Binary'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:when test="@dbtype='richtext'">
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImage = null;
            gridColumnDescriptor<xsl:value-of select="@name"/>.HeaderImageAlignment = Syncfusion.Windows.Forms.Grid.Grouping.HeaderImageAlignment.Left;
            gridColumnDescriptor<xsl:value-of select="@name"/>.MappingName = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.Name = "_<xsl:value-of select="@name"/>";
            gridColumnDescriptor<xsl:value-of select="@name"/>.SerializedImageArray = "";
            this.gridGroupingControl1.TableDescriptor.Columns.Add(gridColumnDescriptor<xsl:value-of select="@name"/>);
			</xsl:when>
			<xsl:otherwise>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:otherwise>
</xsl:choose>
</xsl:for-each>

            this.gridGroupingControl1.TableDescriptor.SortedColumns.AddRange(new Syncfusion.Grouping.SortColumnDescriptor[] {
            new Syncfusion.Grouping.SortColumnDescriptor("Name", System.ComponentModel.ListSortDirection.Ascending)});
            this.gridGroupingControl1.Text = "gridGroupingControl1";
            this.gridGroupingControl1.VersionInfo = "12.4450.0.24";
            // 
            // AnwendungenPerFormGridView
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.Controls.Add(this.gridGroupingControl1);
            this.Name = "<xsl:value-of select="$FormularName"/>PerFormGridView";
            this.Size = new System.Drawing.Size(540, 244);
            this.Load += new System.EventHandler(this.<xsl:value-of select="$FormularName"/>PerFormGridView_Load);
            ((System.ComponentModel.ISupportInitialize)(this.gridGroupingControl1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private Syncfusion.Windows.Forms.Grid.Grouping.GridGroupingControl gridGroupingControl1;
    }
}
</xsl:template>
</xsl:stylesheet>