using DevExpress.ExpressApp;
using lbDMFManager.Module.BusinessObjects;
using System.Text;
using System.Xml;
using System.Xml.Serialization;


namespace lbDMFManager.Module
{
    public class LbDmfExporter
    {
        private readonly IObjectSpace _objectSpace;

        public LbDmfExporter(IObjectSpace objectSpace)
        {
            _objectSpace = objectSpace;
        }

        public string GenerateXml(int applicationId)
        {
            // 1. Die Hauptanwendung aus XAF laden
            var xafApp = _objectSpace.GetObjectByKey<anwendungen>(applicationId);
            if (xafApp == null)
                throw new Exception("Anwendung nicht gefunden.");

            lbDMF2XAF.NewDataSet ds = new lbDMF2XAF.NewDataSet();

            // 2. Das Root-DataSet und lbDMF-Objekt initialisieren
            lbDMF2XAF.lbDMF root = new lbDMF2XAF.lbDMF();

            root.applicationid = xafApp.ID.ToString();
            root.backend = "DatabaseLayerGateway"; // Either Sqlite or ODBC or what is it in XAF?
            root.platform = "windows";

            root.applications = new[] { new lbDMF2XAF.lbDMFApplication {
                ID = xafApp.ID.ToString(),
                name = xafApp.name,
                title = xafApp.titel,
                module = xafApp.modulename,
                functor = xafApp.functor,
                @interface = xafApp.interface1
            }};

            var xafApplicationForms = xafApp.anwendungen_formulare_anwendungid;
            root.applicationformulars = xafApplicationForms.Select(x => new lbDMF2XAF.lbDMFApplicationformular
            {
                ID = x.ID.ToString(),
                applicationid = x.anwendungid.ID.ToString(),
                formularid = x.formularid.ID.ToString()
            }).ToArray();

            var xafForms = xafApp.formulare_anwendungid;
            if (xafForms.Any())
            {
                root.formulare = xafForms.Select(f => new lbDMF2XAF.formular
                {
                    ID = f.ID.ToString(),
                    name = f.name,
                    menuname = f.menuname,
                    toolbarimage = f.toolbarimage,
                    eventname = f.eventname,
                    menuhelp = f.menuhilfe,
                    typid = (f.typ != null) ? f.typ.ID.ToString() : "",
                    applicationid = xafApp.ID.ToString()
                }).ToArray();
            }

            var xafPrimaryKeys = _objectSpace.GetObjects<dbprimarykey>(/* Kriterien */);
            root.primarykeys = xafPrimaryKeys.Select(p => new lbDMF2XAF.lbDMFPrimarykey
            {
                ID = p.ID.ToString(),
                tableid = p.dbtableid.ID.ToString(),
                pktable = p.tablename,
                pkcolumn = p.columnname,
                pkschema = p.tableschema,
                keysequence = p.keysequence.ToString()
            }).ToArray();

            var xafForeignKeys = _objectSpace.GetObjects<dbforeignkey>(/* Kriterien */);
            root.foreignkeys = xafForeignKeys.Select(p => new lbDMF2XAF.lbDMFForeignkey
            {
                ID = p.ID.ToString(),
                tableid = p.dbtableid.ID.ToString(),
                pktable = p.pktable,
                pkschema = p.pkschema,
                pkcolumn = p.pkcolumn,
                fktable = p.fktable,
                fkschema = p.fkschema,
                fkcolumn = p.fkcolumn,
                keysequence = p.keysequence.ToString(),
                updaterule = p.updaterule.ToString(),
                deleterule = p.deleterule.ToString()
            }).ToArray();

            root.dbtables = new lbDMF2XAF.lbDMFDbtables
            {
                count = _objectSpace.GetObjects<dbtable>().Count.ToString(),
                table = _objectSpace.GetObjects<dbtable>().Select(dbt => new lbDMF2XAF.lbDMFDbtablesTable
                {
                    ID = dbt.ID.ToString(),
                    anwendungenid = dbt.anwendungenid != null ? dbt.anwendungenid.ID.ToString() : "",
                    name = dbt.tablename,
                    remarks = dbt.tableremarks
                }).ToArray()
            };

            root.dbcolumns = _objectSpace.GetObjects<dbcolumn>().Select(c => new lbDMF2XAF.lbDMFColumn
            {
                name = c.columnname,
                tablename = c.tablename,
                tableid = c.dbtableid != null ? c.dbtableid.ID.ToString() : "",
                typ = c.typename,
                remarks = c.columnremarks
            }).ToArray();

            var xafFormularFields = _objectSpace.GetObjects<formularfields>(/* Kriterien */);
            root.formularfields = xafFormularFields.Select(ff => new lbDMF2XAF.formular
            {
                ID = ff.ID.ToString(),
                name = ff.name,
                tablename = ff.tablename,
                dbtype = ff.dbtype != null ? ff.dbtype : "",
                isfk = (ff.isfk ? 1 : 0).ToString(),
                fktable = ff.fktable != null ? ff.fktable : "",
                fkname = ff.fkname != null ? ff.fkname : "",
                formularid = ff.formularid.ID.ToString()
            }).ToArray();

            root.columntypes = _objectSpace.GetObjects<column_types>().Select(ct => new lbDMF2XAF.lbDMFColumntype
            {
                tablename = ct.tablename,
                name = ct.name,
                specialcolumn = "false",        // Missing
                controltype = ct.controltype != null ? ct.controltype : "",
                @readonly = "1"                 // Missing
            }).ToArray();

            root.formularactions = _objectSpace.GetObjects<formular_actions>().Select(fa => new lbDMF2XAF.action
            {
                ID = fa.ID.ToString(),
                formularid = fa.formular != null ? fa.formular.ID.ToString() : "",
                actionid = fa.action != null ? fa.action.ID.ToString() : "",
                @event = fa.event1
            }).ToArray();

            root.formularparameter = _objectSpace.GetObjects<formular_parameters>().Select(fp => new lbDMF2XAF.parameter
            {
                ID = fp.ID.ToString(),
                name = fp.parametername,
                value = fp.parametervalue,
                formularid = fp.formularid != null ? fp.formularid.ID.ToString() : ""
            }).ToArray();

            root.applicationparameter = _objectSpace.GetObjects<anwendungs_parameter>().Select(fp => new lbDMF2XAF.parameter
            {
                ID = fp.ID.ToString(),
                name = fp.parametername,
                value = fp.parametervalue,
                applicationid = fp.anwendungid != null ? fp.anwendungid.ID.ToString() : ""
            }).ToArray();

            var xafActions = _objectSpace.GetObjects<actions>(/* Kriterien */);
            root.actions = xafActions.Select(a => new lbDMF2XAF.action
            {
                ID = a.ID.ToString(),
                name = a.name,
                source = a.source,
                typ = a.typ != null ? a.typ.ID.ToString() : "",
                target = a.target,
                applicationid = a.anwendungenid != null ? a.anwendungenid.ID.ToString() : ""
            }).ToArray();

            root.actiontypes = _objectSpace.GetObjects<action_types>().Select(at => new lbDMF2XAF.lbDMFType
            {
                ID = at.ID.ToString(),
                typename = at.bezeichnung,
                handler = at.action_handler,
                module = at.module
            }).ToArray();

            //root.actionsteps = new lbDMF2XAF.action[_objectSpace.GetObjects<action_steps>(/* Kriterien */).Count];
            //foreach (var action in xafActions)
            //{
            // --- MAPPING: Actions (Die Business Logik / State Machine) ---
            root.actionsteps = _objectSpace.GetObjects<action_steps>(/* Kriterien */)
            //.Where(x => x.actionid == null || x.actionid != null && x.actionid.ID == action.ID)
            .OrderBy(x => x.actionid)
            .ThenBy(x => x.a_order_nr)
            .Select(action_step => new lbDMF2XAF.action
            {
                ID = action_step.ID.ToString(),
                actionid = action_step.actionid != null ? action_step.actionid.ID.ToString() : "", //action.ID.ToString(),
                substep = action_step.a_order_nr.ToString(),
                stepname = action_step.bezeichnung,
                what = action_step.what,
                steptyp = action_step.type != null ? action_step.type.ID.ToString() : ""
            }).ToArray();
            //}

            root.actionsteptransitions = _objectSpace.GetObjects<action_step_transitions>().Select(ast => new lbDMF2XAF.lbDMFActionsteptransition
            {
                ID = ast.ID.ToString(),
                description = ast.description,
                expression = ast.expression,
                dst_actionid = ast.dst_actionid != null ? ast.dst_actionid.ID.ToString() : "",
                src_actionid = ast.src_actionid != null ? ast.src_actionid.ID.ToString() : ""
            }).ToArray();

            root.actionparameters = _objectSpace.GetObjects<action_parameters>().Select(ap => new lbDMF2XAF.lbDMFActionparameter
            {
                ID = ap.ID.ToString(),
                description = ap.description,
                name = ap.name,
                value = ap.value1,
                intarface = ap.interface1,
                actionid = ap.actionid != null ? ap.actionid.ID.ToString() : "",
            }).ToArray();

            root.actionstepparameters = _objectSpace.GetObjects<action_step_parameter>().Select(p => new lbDMF2XAF.lbDMFActionstepparameter
            {
                ID = p.ID.ToString(),
                description = p.description,
                name = p.name,
                value = p.value1,
                intarface = p.interface1, // Beachte das 'intarface' aus der XSD!
                actionid = p.action_step_id != null ? p.action_step_id.ID.ToString() : ""
            }).ToArray();

            // Alles in das DataSet packen (Choice-Element in XSD)
            //ds.Item = root;

            XmlWriterSettings settings = new XmlWriterSettings
            {
                Indent = true,                // Für Lesbarkeit eingerückt
                OmitXmlDeclaration = true,    // ENTFERNT DEN XML-HEADER
                Encoding = new UTF8Encoding(false) // Verhindert Byte Order Mark (BOM)
            };

            // 2. Standard-Namespaces (xmlns:xsi etc.) unterdrücken
            XmlSerializerNamespaces namespaces = new XmlSerializerNamespaces();
            namespaces.Add("", ""); // Leerer Namespace entfernt die Standard-Attribute am Root

            using (var stringWriter = new StringWriter())
            {
                using (var writer = XmlWriter.Create(stringWriter, settings))
                {
                    // 3. Nur den inneren lbDMF-Typ serialisieren
                    XmlSerializer serializer = new XmlSerializer(typeof(lbDMF2XAF.lbDMF));
                    serializer.Serialize(writer, root, namespaces);
                }
                return stringWriter.ToString();
            }
        }
    }
}
