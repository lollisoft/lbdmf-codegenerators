<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<!--
lbDMF - Distributed Multiplatform Framework
*******************************************

    DMF Distributed Multiplatform Framework (the initial goal of this library)
    This file is part of lbDMF.
    Copyright (C) 2000-2015  Lothar Behrens (lothar.behrens@lollisoft.de)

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

<xsl:template name="ToolStripBuilder.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using Microsoft.Practices.CompositeUI;
using Syncfusion.Windows.Forms.Tools;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;

namespace ShellCommon.Helper
{
    public class ToolStripBuilder
    {
        /// &lt;summary&gt;
        /// Adds a toolstripEx object to the panel registered in the workitem
        /// &lt;/summary&gt;
        /// &lt;param name="extensionSite"&gt;&lt;/param&gt;
        /// &lt;param name="toolStripText"&gt;&lt;/param&gt;
        /// &lt;param name="registersite"&gt;&lt;/param&gt;
        /// &lt;param name="layoutStyle"&gt;&lt;/param&gt;
        /// &lt;param name="workItem"&gt;&lt;/param&gt;
        /// &lt;param name="width"&gt;&lt;/param&gt;
        /// &lt;param name="height"&gt;&lt;/param&gt;
        public void AddToolStrip(string extensionSite, string toolStripText, string registersite, ToolStripLayoutStyle layoutStyle, WorkItem workItem, int width, int height)
        {
            ToolStripEx toolStrip = new ToolStripEx();
            toolStrip.GripStyle = ToolStripGripStyle.Hidden;
            toolStrip.State = ToolStripEx.ToolStripExState.Expanded;
            toolStrip.Text = toolStripText;
            toolStrip.AutoSize = false;
            toolStrip.LayoutStyle = layoutStyle;
            toolStrip.Size = new Size(width, height);
            toolStrip.GripStyle = ToolStripGripStyle.Hidden;
            workItem.UIExtensionSites[extensionSite].Add&lt;ToolStripEx&gt;(toolStrip);
            workItem.UIExtensionSites.RegisterSite(registersite, toolStrip);
        }

        /// &lt;summary&gt;
        /// creates a new instance of ToolStripButton object based on the parameters passed and returns it
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripButton AddToolStripButton(String displayText, Image img)
        {
            ToolStripButton button = null;
            if (img != null)
                button = new ToolStripButton(displayText, img);
            else if (displayText == null)
                button = new ToolStripButton(img);
            else
                button = new ToolStripButton(displayText);
            button.AutoSize = true;
            return button;
        }

        /// &lt;summary&gt;
        /// Overloaded function to create an instance of ToolStripButton
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="textImageRelation"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripButton AddToolStripButton(String displayText, Image img, TextImageRelation textImageRelation, bool imageScaling)
        {
            ToolStripButton button = AddToolStripButton(displayText, img);
            button.TextImageRelation = textImageRelation;
            if (!imageScaling)
                button.ImageScaling = ToolStripItemImageScaling.None;
            return button;
        }

        /// &lt;summary&gt;
        /// Overloaded function to create an instance of ToolStripButton along with its commandName to relate it to the CommandHandler object
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="commandName"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripButton AddToolStripButton(String displayText, Image img, String commandName, WorkItem parentWorkItem)
        {
            ToolStripButton button = AddToolStripButton(displayText, img);
            parentWorkItem.Commands[commandName].AddInvoker(button, "Click");
            return button;
        }


        /// &lt;summary&gt;
        /// creates a new instance of ToolStripComboBox with the specified parameters and returns it
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="width"&gt;&lt;/param&gt;
        /// &lt;param name="height"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripComboBox AddToolStripCombo(string displayText, int width, int height)
        {
            ToolStripComboBox combo = new ToolStripComboBox();
            combo.Name = displayText;
            combo.Size = new Size(width, height);
            return combo;
        }

        /// &lt;summary&gt;
        /// Creates a new ToolStripDropDownButton object with the speicified pararmeters and returns it
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="menuItems"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="displayImage"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripDropDownButton AddToolStripDropDownButton(string displayText, string[] menuItems, Image[] img, Image displayImage)
        {
            ToolStripDropDownButton dropDownItem = new ToolStripDropDownButton();
            if (displayImage != null)
                dropDownItem.Image = displayImage;
            if (displayText != null)
                dropDownItem.Text = displayText;
            int i = 0;
            foreach (string s in menuItems)
            {
                dropDownItem.DropDownItems.Add(GetMenuItem(img, i, s));
                i++;
            }
            return dropDownItem;
        }

        public ToolStripDropDownButton AddToolStripDropDownButton(string displayText, string[] menuItems, Image[] img, Image displayImage, bool imageScaling)
        {
            ToolStripDropDownButton dropDownItem = AddToolStripDropDownButton(displayText, menuItems, img, displayImage);
            if (!imageScaling)
                dropDownItem.ImageScaling = ToolStripItemImageScaling.None;
            return dropDownItem;
        }

        /// &lt;summary&gt;
        /// Overloaded function that creates a new instance of ToolStripDropDown button instance and adds the CommandName to the object invoker
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="menuItems"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="displayImage"&gt;&lt;/param&gt;
        /// &lt;param name="commandName"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripDropDownButton AddToolStripDropDownButton(string displayText, string[] menuItems, Image[] img, Image displayImage, bool imageScaling, string[] commandName, WorkItem parentWorkItem)
        {
            ToolStripDropDownButton dropDownButton = AddToolStripDropDownButton(displayText, menuItems, img, displayImage);
            if (!imageScaling)
                dropDownButton.ImageScaling = ToolStripItemImageScaling.None;
            int i = 0;
            foreach (ToolStripItem menuItem in dropDownButton.DropDownItems)
            {
                if (commandName != null &amp;&amp; commandName.Length != i &amp;&amp; commandName[i] != null)
                {
                    parentWorkItem.Commands[commandName[i]].AddInvoker(menuItem, "Click");
                }
                i++;
            }
            return dropDownButton;
        }


        /// &lt;summary&gt;
        /// Creates a new ToolStripSplitButton object instance with the specified parameters and returns it
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="menuItems"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="displayImg"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripSplitButton AddToolStripSplitButton(string displayText, string[] menuItems, Image[] img, Image displayImg)
        {
            ToolStripSplitButton splitButton = new ToolStripSplitButton();
            if (displayImg != null)
                splitButton.Image = displayImg;
            if (displayText != null)
                splitButton.Text = displayText;
            int i = 0;
            if (menuItems != null)
            {
                foreach (string s in menuItems)
                {
                    splitButton.DropDownItems.Add(GetMenuItem(img, i, s));
                    i++;
                }
            }
            return splitButton;
        }

        /// &lt;summary&gt;
        /// helper function that creates a ToolStripMenuItem instance
        /// &lt;/summary&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="i"&gt;&lt;/param&gt;
        /// &lt;param name="s"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripMenuItem GetMenuItem(Image[] img, int i, string s)
        {
            ToolStripMenuItem menuItem = null;
            if (img != null &amp;&amp; img.Length != i &amp;&amp; img[i] != null)
                menuItem = new ToolStripMenuItem(s, img[i]);
            else
                menuItem = new ToolStripMenuItem(s);
            menuItem.Text = s;
            return menuItem;
        }

        /// &lt;summary&gt;
        /// Overloaded function that creates a new instance of ToolStripSplitButton, Sets the TextImageRelation and Imagescaling property 
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="menuItems"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="displayImg"&gt;&lt;/param&gt;
        /// &lt;param name="textImageRelation"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripSplitButton AddToolStripSplitButton(string displayText, string[] menuItems, Image[] img, Image displayImg, TextImageRelation textImageRelation, bool imageScaling)
        {
            ToolStripSplitButton splitButton = AddToolStripSplitButton(displayText, menuItems, img, displayImg);
            splitButton.TextImageRelation = textImageRelation;
            if (!imageScaling)
                splitButton.ImageScaling = ToolStripItemImageScaling.None;
            return splitButton;
        }

        /// &lt;summary&gt;
        /// Overloaded function that creates a new instance of ToolStripSplitButton and adds the CommandName to the object invoker
        /// &lt;/summary&gt;
        /// &lt;param name="displayText"&gt;&lt;/param&gt;
        /// &lt;param name="menuItems"&gt;&lt;/param&gt;
        /// &lt;param name="img"&gt;&lt;/param&gt;
        /// &lt;param name="displayImg"&gt;&lt;/param&gt;
        /// &lt;param name="commandName"&gt;&lt;/param&gt;
        /// &lt;returns&gt;&lt;/returns&gt;
        public ToolStripSplitButton AddToolStripSplitButton(string displayText, string[] menuItems, Image[] img, Image displayImg, string[] commandName, WorkItem parentWorkItem)
        {
            ToolStripSplitButton splitButton = AddToolStripSplitButton(displayText, menuItems, img, displayImg);
            int i = 0;
            foreach (ToolStripItem menuItem in splitButton.DropDownItems)
            {
                if (commandName != null &amp;&amp; commandName.Length != i &amp;&amp; commandName[i] != null)
                {
                    parentWorkItem.Commands[commandName[i]].AddInvoker(menuItem, "Click");
                }
                i++;
            }
            return splitButton;
        }

    }
}
</xsl:template>
</xsl:stylesheet>