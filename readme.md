# Collection of code generators for the lbdmf project

This collection contains templates for generating software projects used by the [lbdmf project](https://github.com/lollisoft/lbdmf) targeting various UI frameworks.

## The Edwards Index App - an Jonathan Edwards Miscellanies as a software solution prototype
The first [app](https://github.com/lollisoft/EdwardsIndexApp) is a [CAB DevExpress Generated App](https://github.com/lollisoft/lbdmf-codegenerators/tree/main/CAB.DevExpress.Generator) implementing the Jonathan Edwards [Miscellanies](https://www.youtube.com/watch?v=fqq-4-LiFVs) as a software. The Jonathan Edwards Miscellanies note taking system is an interresting system to manage bookmarks and notes for these bookmarks for Bibles or any other books. The Edwards Index App is the digital version of that 18th-century "Miscellanies" indexing system of theologian Jonathan Edwards.

The result for that app within a chat (Google AI) helped me to get some basic database table schema and I put that in form of an UML model to quickly create the app. The [UML](https://github.com/lollisoft/EdwardsIndexApp/tree/main/EdwardsIndexApp) model (with later made extensions regarding masterdetail_action stereotype and named relation):

![UML Class Diagram](Images/UMLModel.png)

And here is the running application with the [CAB DevExpress Generator](https://github.com/lollisoft/lbdmf-codegenerators/tree/main/CAB.DevExpress.Generator):

![Running Application Architecture](Images/Running%20app.png)

The Theme table showing the annotations detail table that is modeled by the masterdetail_action stereotype and named relation:

![The Theme table](Images/Theme.png)

Here you see some other affected views showing tables and related tables or dropdown elements by the aforementioned stereotype and named relation:

![The Annotatioooon table](Images/Annotation.png)

The IndexMarker table showing the related annotations:

![The IndexMarker table showing the related annotations](Images/IndexMarker_Annotation.png)

The IndexMarker table showing the related book coordinates:

![The IndexMarker table showing the related book coordinates](Images/IndexMarker_BookCoordinate.png)

Interestingly is a COCOMO [calculation](https://openhub.net/p/EdwardsIndexApp/estimated_cost) that seems to be very off. Today it only tells that in an earlyer time when the COCOMO calculation model was implemented, much more time was needed to implement such an application.

![COCOMO numbers](Images/CostEstimation.png)
