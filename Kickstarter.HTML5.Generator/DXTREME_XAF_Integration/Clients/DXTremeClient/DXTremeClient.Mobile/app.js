
$(function() {
    
    DXTremeClient.app = new DevExpress.framework.html.HtmlApplication({
        // Prior to version 15.1.3: https://www.devexpress.com/Support/WhatsNew/DevExtreme/files/15.1.3.bc.xml
		// ns: DXTremeClient,
		namespace: DXTremeClient,
        viewPortNode: document.getElementById("viewPort"),
        defaultLayout: DXTremeClient.config.defaultLayout,
        navigation: DXTremeClient.config.navigation
    });


    DXTremeClient.getImageUrl = function (base64Data) {
        if (!base64Data) {
            return "images/NoImage.jpg";
        }
        return "data:image/jpg;base64," + base64Data;
    };

    //try {
        //DXTremeClient.DataManipulationRight = DataManipulationRight("http://localhost:54002/CustomAuthenticationDataService.svc");//DXTremeClient.db._url);
        DXTremeClient.DataManipulationRight = DataManipulationRight(DXTremeClient.db._url);
    //} catch (e) {
        // Another dialog is shown
    //}
    DXTremeClient.app.router.register(":view/:id", { view: "Contact", id: undefined });
    DXTremeClient.app.router.register(":view/:id", { view: "About", id: undefined });
    DXTremeClient.app.router.register("LogOn/:id", { view: "LogOn", oid: undefined });
});
