# This is a generator for XSLT templates that literally copies code into it's xsl caunterpart

The creation of XSLT code generators is tedious when you write all the files manually. It is also more complex when you think of files that are to be copied but are literrally consist of reusable code that is not yet ready within a library.

The so to say library code therefore needs always generated within the target code and is not a referenced library solution.

To make that code quicklier into a xslt template, I have tried to harvest the code. With the help of AI, I was able to step by step construct that template generator by providng the input files by appending several directory commands (for example dir /s *.cs, dir /s *.sln, dir /s *.csproj).

These directory commands were appended to a files.txt input file for the harvest mechanism to be developed. I instructed AI to step by step construct the harvest Powershell script starting with a batch file first. AI then decided to use Powershell as it got more complex.

The remaining AI conversation and testing iterations fine tuned the resulting Powershell script until my sample project was fully reproducable as a plain copy the XSLT generator produced.

## How to use the generator

I have defined step by step, what file types need to be included into a Visual Studio XAF solution. The result then was added to a batch file for reuse of XAF projects to be able to quickly modify and adapt the template at the stage of plain copy mode.

The resulting batch file is genfiles.bat. Within that batch file are multiple commands for harvesting code files and then multiple commands for harvesting binary files as assents. The XSLT generator therefore contains two main files to be applied. One is for generating the project and the other is for generating a copy assets batch file to place the binary assets into their respective locations in the generated solution as of the harvested solution.

The assets copy batch file then has to be executed before the Visual Studio solution gets opened and built. If you forget to execute the assets copy batch file, the binary files would be reported as missing.

To create a XSLT template with the Powershell scripts, you have to execute the following commands and before that adopt the path parameters within the Powershell scripts to your environment and change the output files to your corresponding output files:

powershell -ExecutionPolicy Bypass -File .\KIBootstrapV1.ps1 -FilesTxt "Q:\Develop\Projects\ReferenzProjekte\XAF\lbDMFManager\files.txt"

powershell -ExecutionPolicy Bypass -File .\KIBootstrapImagesV1.ps1 -ImagesTxt "Q:\Develop\Projects\ReferenzProjekte\XAF\lbDMFManager\images.txt"

## Future steps

I may add a functionality to harvest complete library solution binary assets to be integrated in a meaningful manner and include complete Innosetup project generation. For now, this is only a state that is able to publish.