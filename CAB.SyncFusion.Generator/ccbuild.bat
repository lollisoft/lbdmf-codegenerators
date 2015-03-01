
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\Products\CAB.SyncFusion.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\Products\CAB.SyncFusion.Generator

%WORKSPACE%\Products\CAB.SyncFusion.Generator\make_product.bat
