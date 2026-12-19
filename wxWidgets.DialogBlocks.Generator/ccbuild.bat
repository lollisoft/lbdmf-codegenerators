
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\lbdmfcodegenerators\wxWidgets.DialogBlocks.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\lbdmfcodegenerators\wxWidgets.DialogBlocks.Generator

%WORKSPACE%\lbdmfcodegenerators\wxWidgets.DialogBlocks.Generator\make_product.bat
