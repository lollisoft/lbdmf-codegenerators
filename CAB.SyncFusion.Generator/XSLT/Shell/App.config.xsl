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

<xsl:template name="App.config">
<xsl:param name="ApplicationID"/>
<xsl:param name="ApplicationName"/>
<xsl:param name="OldToolsVersion"/>
<xsl:param name="TargetFrameworkVersion"/>
<xsl:param name="CustomDataStorePath"/>
<xsl:param name="CustomDataStoreFile"/>&lt;?xml version="1.0"?&gt;
&lt;configuration&gt;
  &lt;configSections&gt;
    &lt;section name="hibernate-configuration" type="NHibernate.Cfg.ConfigurationSectionHandler,NHibernate"/&gt;
    &lt;section name="log4net" type="log4net.Config.Log4NetConfigurationSectionHandler, log4net"/&gt;
  &lt;/configSections&gt;
<xsl:variable name="DBPath">
				<xsl:choose>
					<xsl:when test="$CustomDataStorePath!=''"><xsl:value-of select="$CustomDataStorePath"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="$ApplicationName"/>DataStoreService</xsl:otherwise>
				</xsl:choose>
				</xsl:variable>
				<xsl:variable name="DBFile">
				<xsl:choose>
					<xsl:when test="$CustomDataStoreFile!=''"><xsl:value-of select="$CustomDataStoreFile"/></xsl:when>
					<xsl:otherwise><xsl:value-of select="$ApplicationName"/></xsl:otherwise>
				</xsl:choose>
</xsl:variable>
				
  &lt;appSettings file="appSettings.config"&gt;&lt;/appSettings&gt;
  &lt;connectionStrings&gt;&lt;/connectionStrings&gt;

  &lt;hibernate-configuration xmlns="urn:nhibernate-configuration-2.2"&gt;
    &lt;session-factory name="tidn.main"&gt;
      &lt;property name="connection.provider"&gt;NHibernate.Connection.DriverConnectionProvider&lt;/property&gt;
      &lt;property name="connection.driver_class"&gt;NHibernate.Driver.SQLite20Driver&lt;/property&gt;
      &lt;!--
			For web applications, use like this
			&lt;property name="connection.connection_string"&gt;Data Source=|DataDirectory|data_file.db;Version=3&lt;/property&gt;
			--&gt;
      &lt;property name="connection.connection_string"&gt;Data Source=c:\<xsl:value-of select="$DBPath"/>\<xsl:value-of select="$DBFile"/>.db3;Version=3&lt;/property&gt;
      &lt;property name="show_sql"&gt;false&lt;/property&gt;
      &lt;property name="dialect"&gt;NHibernate.Dialect.SQLiteDialect&lt;/property&gt;
      &lt;property name="query.substitutions"&gt;true=1;false=0&lt;/property&gt;
    &lt;/session-factory&gt;
  &lt;/hibernate-configuration&gt;

  &lt;log4net&gt;
    &lt;appender name="LogFileAppender" type="log4net.Appender.FileAppender, log4net"&gt;
      &lt;param name="File" value="errorlog.txt"/&gt;
      &lt;param name="AppendToFile" value="true"/&gt;
      &lt;layout type="log4net.Layout.PatternLayout, log4net"&gt;
        &lt;param name="ConversionPattern" value="%d [%t] %-5p %c [%x] &amp;lt;%X{auth}&amp;gt; - %m%n"/&gt;
      &lt;/layout&gt;
    &lt;/appender&gt;

    &lt;!--&lt;appender name="LogDB" type="TrendsInDotnet.ErrorLog.SqliteLog4netAppender, TrendsInDotnet.Core"&gt;
			&lt;layout type="log4net.Layout.PatternLayout"&gt;
				&lt;conversionPattern value="%m" /&gt;
			&lt;/layout&gt;
		&lt;/appender&gt;--&gt;

    &lt;appender name="rollingFile"
			  type="log4net.Appender.RollingFileAppender,log4net" &gt;

      &lt;param name="File" value="log.txt" /&gt;
      &lt;param name="AppendToFile" value="false" /&gt;
      &lt;param name="RollingStyle" value="Date" /&gt;
      &lt;param name="DatePattern" value="yyyy.MM.dd'.txt'" /&gt;
      &lt;param name="StaticLogFileName" value="true" /&gt;

      &lt;layout type="log4net.Layout.PatternLayout,log4net"&gt;
        &lt;param name="ConversionPattern"
				  value="%d [%t] %-5p %c - %m%n" /&gt;
      &lt;/layout&gt;
    &lt;/appender&gt;

    &lt;appender name="ConsoleAppender" type="log4net.Appender.ConsoleAppender"&gt;
      &lt;layout type="log4net.Layout.PatternLayout"&gt;
        &lt;conversionPattern value="%date - %message%newline"/&gt;
      &lt;/layout&gt;
    &lt;/appender&gt;


    &lt;logger name="NHibernate.SQL" additivity="false"&gt;
      &lt;level value="DEBUG"/&gt;
      &lt;appender-ref ref="rollingFile"/&gt;
    &lt;/logger&gt;
    &lt;!-- ALL/DEBUG/INFO/WARN/ERROR/FATAL/OFF --&gt;
    &lt;root&gt;
      &lt;priority value="ERROR"/&gt;
      &lt;appender-ref ref="rollingFile"/&gt;
    &lt;/root&gt;
  &lt;/log4net&gt;

  &lt;startup&gt;
    &lt;supportedRuntime version="v4.0" sku=".NETFramework,Version=v4.0"/&gt;
  &lt;/startup&gt;
&lt;/configuration&gt;
</xsl:template>
</xsl:stylesheet>