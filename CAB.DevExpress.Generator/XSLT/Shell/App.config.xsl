<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exsl="http://exslt.org/common" extension-element-prefixes="exsl">
<xsl:import href="../exsl.xsl"/>

<xsl:template name="App.config">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
&lt;?xml version="1.0" encoding="utf-8"?&gt;
&lt;configuration&gt;
	&lt;configSections&gt;
		&lt;section name="shellitems" type="<xsl:value-of select="$ApplicationName"/>Shell.ShellItemsSection, <xsl:value-of select="$ApplicationName"/>Shell" /&gt;
		&lt;section name="CompositeUI" type="Microsoft.Practices.CompositeUI.Configuration.SettingsSection, Microsoft.Practices.CompositeUI" allowExeDefinition="MachineToLocalUser" /&gt;
	&lt;/configSections&gt;
	&lt;CompositeUI&gt;
		&lt;!--&lt;visualizer&gt;
			&lt;add type="SampleVisualizations.WorkItemVisualization, SampleVisualizations" /&gt;
		&lt;/visualizer&gt;--&gt;
		&lt;services&gt;
			&lt;add serviceType="Microsoft.Practices.CompositeUI.Services.IStatePersistenceService, Microsoft.Practices.CompositeUI" instanceType="Microsoft.Practices.CompositeUI.Services.IsolatedStorageStatePersistenceService, Microsoft.Practices.CompositeUI" /&gt;
		&lt;/services&gt;
	&lt;/CompositeUI&gt;
	&lt;shellitems&gt;
		&lt;menuitems&gt;
			&lt;add id="1" site="MainMenu" label="&amp;amp;Help" register="true" registrationsite="Help" /&gt;
			&lt;add id="2" site="ToolBar;Help;RibbonPageHeader;RibbonAppMenuBottomPane=SimpleButton" label="&amp;amp;About" glyph="About16" largeglyph="About32" commandname="HelpAboutCommand" key="F1" /&gt;
			&lt;add id="3" site="FileDropDown;RibbonAppMenuBottomPane=SimpleButton" label="E&amp;amp;xit" glyph="Exit16" largeglyph="Exit32" commandname="ExitCommand" key="Alt, F4" /&gt;
		&lt;/menuitems&gt;
	&lt;/shellitems&gt;

    &lt;system.web&gt;
        &lt;httpModules&gt;
            &lt;add name="ASPxHttpHandlerModule" type="DevExpress.Web.ASPxClasses.ASPxHttpHandlerModule, DevExpress.Web.v11.1, Version=11.1.7.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
        &lt;/httpModules&gt;
    &lt;/system.web&gt;

    &lt;system.webServer&gt;
        &lt;modules&gt;
            &lt;add name="ASPxHttpHandlerModule" type="DevExpress.Web.ASPxClasses.ASPxHttpHandlerModule, DevExpress.Web.v11.1, Version=11.1.7.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" /&gt;
        &lt;/modules&gt;
    &lt;/system.webServer&gt;
&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>