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

<xsl:template name="ServiceBase.cs">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>using <xsl:value-of select="$ApplicationName"/>.Common;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;

namespace <xsl:value-of select="$ApplicationName"/>.Services
{
    public class ServiceBase&lt;T&gt;
    {
        protected IList&lt;T&gt; collanwendungen = new List&lt;T&gt;();

        private void list_ListChanged(object sender, ListChangedEventArgs e)
        {
            if (collanwendungen.Count &gt;= e.NewIndex)
            {
                if (e.ListChangedType == ListChangedType.ItemChanged)
                {
                    T item = collanwendungen[e.NewIndex];

                    Save(item);
                }
            }
        }

        public void Save(T current)
        {
            try
            {
                using (var _session = NHibernateWrapper.GetSessionFactory().OpenSession())
                {
                    _session.SaveOrUpdate(current);

                    _session.Flush();
                }
            }
            catch (Exception e)
            {

            }
        }

        public void Add(T current)
        {
            try
            {
                using (var _session = NHibernateWrapper.GetSessionFactory().OpenSession())
                {
                    _session.Save(current);

                    _session.Flush();
                }
            }
            catch (Exception e)
            {

            }
        }

        public void Delete(T current)
        {
            try
            {
                using (var _session = NHibernateWrapper.GetSessionFactory().OpenSession())
                {
                    _session.Delete(current);

                    _session.Flush();
                }
            }
            catch (Exception e)
            {

            }
        }

        public BindingList&lt;T&gt; Load()
        {
            try
            {
                using (var _session = NHibernateWrapper.GetSessionFactory().OpenSession())
                {
                    collanwendungen = _session.CreateCriteria(typeof(T)).List&lt;T&gt;();
                }
            }
            catch (Exception e)
            {
                collanwendungen = new List&lt;T&gt;();
            }

            var list = new BindingList&lt;T&gt;(collanwendungen);

            list.ListChanged += list_ListChanged;

            return list;
        }

        public int Count()
        {
            return collanwendungen.Count;
        }

        public T GetByIndex(int index)
        {
            return collanwendungen[index];
        }
    }
}
</xsl:template>
</xsl:stylesheet>