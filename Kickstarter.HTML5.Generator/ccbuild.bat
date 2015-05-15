
@REM Simulate first startup

echo --------------------------------------------------------------------------------- > readme.txt
echo * JENKINS                                                                       * >> readme.txt
echo --------------------------------------------------------------------------------- >> readme.txt 

call %WORKSPACE%\Products\Kickstarter.HTML5.Generator\watcomenv.bat none JENKINS

cd %WORKSPACE%\Products\Kickstarter.HTML5.Generator

%WORKSPACE%\Products\Kickstarter.HTML5.Generator\make_product.bat
