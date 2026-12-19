
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\lbdmfcodegenerators\CAB.SyncFusion.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\lbdmfcodegenerators\CAB.SyncFusion.Generator

%WORKSPACE%\lbdmfcodegenerators\CAB.SyncFusion.Generator\make_product.bat
