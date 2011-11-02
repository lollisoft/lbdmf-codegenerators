<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../exsl.xsl"/>

<xsl:template name="ProfileCatalog.xml">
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