
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\Products\CAB.DevExpress.Generator\watcomenv.bat none JENKINS

%WORKSPACE%\make_product.bat
