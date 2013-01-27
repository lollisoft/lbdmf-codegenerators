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
<xsl:import href="../exsl.xsl"/>

<xsl:template name="SkinMenu.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
using System.Collections.Generic;
using DevExpress.LookAndFeel;
using DevExpress.Skins;
using DevExpress.XtraBars;

namespace <xsl:value-of select="$ApplicationName"/>Shell
{
	public class SkinMenu : BarSubItem
	{
		private readonly Bar bar;

		/// &lt;summary&gt;
		/// 
		/// &lt;/summary&gt;
		/// &lt;param name="bar"&gt;&lt;/param&gt;
		public SkinMenu(Bar bar)
		{
			this.bar = bar;
			Manager = bar.Manager;
			AddAllMenuItems();
		}

		private void AddAllMenuItems()
		{
			Caption = "Skins";

			foreach (string skinName in GetSortedSkinNames())
			{
				BarItem menuItem = new BarCheckItem(bar.Manager, SkinManager.DefaultSkinName == skinName ? true : false)
				                   	{Caption = skinName};
				menuItem.ItemClick += OnSwitchSkin;
				AddItem(menuItem);
			}
		}

		private static List&lt;string&gt; GetSortedSkinNames()
		{
			var skinNames = new List&lt;string&gt;(SkinManager.Default.Skins.Count);

			foreach (SkinContainer skinContainer in SkinManager.Default.Skins)
				skinNames.Add(skinContainer.SkinName);

			skinNames.Sort();
			return skinNames;
		}

		private static void OnSwitchSkin(object sender, ItemClickEventArgs e)
		{
			var item = e.Item as BarCheckItem;
			if (item == null) return;
			UserLookAndFeel.Default.SetSkinStyle(item.Caption);
		}

		protected override void OnPopup()
		{
			base.OnPopup();
			foreach (BarItemLink item in ItemLinks)
			{
				if (item.Item is BarCheckItem)
					((BarCheckItem) item.Item).Checked = UserLookAndFeel.Default.ActiveSkinName == item.Caption;
			}
		}
	}
}
</xsl:template>
</xsl:stylesheet>