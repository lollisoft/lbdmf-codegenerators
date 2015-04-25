
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\Products\wxWidgets.DialogBlocks.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\Products\wxWidgets.DialogBlocks.Generator

%WORKSPACE%\Products\wxWidgets.DialogBlocks.Generator\make_product.bat
