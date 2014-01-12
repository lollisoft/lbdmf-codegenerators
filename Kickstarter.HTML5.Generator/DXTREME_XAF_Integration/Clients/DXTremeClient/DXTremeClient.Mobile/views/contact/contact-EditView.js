
DXTremeClient.ContactEdit = function (params) {
    var viewModel = {
        ErrorMessage: ko.observable(),
        DoNotify: ko.observable(true),
        contact: new DXTremeClient.ContactViewModel(),
        dbValidationErrorHandle: function (error) {
            if (error.httpStatus == 403) {
                viewModel.ErrorMessage("Security error!\r\n" + error.description);
                var overlay = $("#overlay").data("dxOverlay");
                overlay.show();
            }
        },

        handleSave: function () {
            if (params.id !== undefined)
                viewModel.update();
            else
                viewModel.insert();

            if (this.DoNotify) {
                var overlay = $("#saveSuccessful").data("dxPopup");
                overlay.show();
            }
        },

        handleSaveSuccessful: function () {
            var popup = $("#saveSuccessful").data("dxPopup");
            popup.hide();
        },

        doNotNotify: function () {
            this.DoNotify = false;
            var popup = $("#saveSuccessful").data("dxPopup");
            popup.hide();
        },

        load: function () {
            var self = this;
            DXTremeClient.db.Contact.byKey(params.id).done(function (data) {
                self.contact.fromJS(data);
            });
        },
        update: function () {
            DXTremeClient.db.Contact.update(params.id, viewModel.contact.toJS_Save()).done(function () {
                //DXTremeClient.app.navigate("ContactDetails/" + params.id);
                //self.close();
            });
        },

        insert: function () {
            DXTremeClient.db.Contact.insert(viewModel.contact.toJS()).done(function () {
                DXTremeClient.app.navigate("Contact");
            });
        },

        viewShown: function () {
            var self = this;
            DXTremeClient.db.addErrorHandler(self.dbValidationErrorHandle);
            if (params.id !== undefined) {
                this.load();
            }
        },

        hideOverlay: function () {
            var overlay = $("#overlay").data("dxOverlay");
            overlay.hide();
        }
    };
    return viewModel;
};
