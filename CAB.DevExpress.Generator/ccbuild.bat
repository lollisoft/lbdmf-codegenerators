
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\lbdmfcodegenerators\CAB.DevExpress.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\lbdmfcodegenerators\CAB.DevExpress.Generator

%WORKSPACE%\lbdmfcodegenerators\CAB.DevExpress.Generator\make_product.bat
