# Collection of code generators for the lbdmf project

This collection contains templates for generating software projects targeting various UI frameworks.

## The Edwards Index App - an Jonathan Edwards Miscellanies as a software solution prototype
The Jonathan Edwards [Miscellanies](https://www.youtube.com/watch?v=fqq-4-LiFVs) is an interresting system to manage bookmarks and notes for Bibles or any other books. The Edwards Index App is the digital version of that 18th-century "Miscellanies" indexing system of theologian Jonathan Edwards.

The result for that app by an Google AI chat helped me to get some basic database table schema and I put that in form of an UML model as of:

![UML Class Diagram](Images/UMLModel.png)

And here is the running application with the [CAB DevExpress Generator](https://github.com/lollisoft/lbdmf-codegenerators/tree/main/CAB.DevExpress.Generator):

![Running Application Architecture](Images/Running%20app.png)

Interestingly is a COCOMO [calculation](https://openhub.net/p/EdwardsIndexApp/estimated_cost) that seems to be very off. Today it only tells that in an earlyer time when the COCOMO calculation model was implemented, much more time was needed to implement such an application.

![COCOMO numbers](Images/CostEstimation.png)
