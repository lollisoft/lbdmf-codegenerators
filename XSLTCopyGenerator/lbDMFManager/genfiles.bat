dir /s *.sln > files.txt
dir /s *.csproj >> files.txt
dir /s *.config >> files.txt
dir /s *.cs >> files.txt
dir /s *.xafml >> files.txt
dir /s *.txt >> files.txt
dir /s *.xml >> files.txt
dir /s *.html >> files.txt
dir /s *.cshtml >> files.txt
dir /s *.pubxml >> files.txt
dir /s *.css >> files.txt
dir /s *.tt >> files.txt
dir /s *.ttinclude >> files.txt
dir /s *.json >> files.txt
dir /s *.razor >> files.txt
dir /s *.resx >> files.txt

dir /s *.ico > images.txt
REM dir /s *.pfx >> images.txt
dir /s *.svg >> images.txt
dir /s *.png >> images.txt

dir /s ..\lbDMF2XAF\*.csproj >> files.txt
dir /s ..\lbDMF2XAF\*.cs >> files.txt
dir /s ..\lbDMF2XAF\*.resx >> files.txt
dir /s ..\lbDMF2XAF\*.xml >> files.txt
dir /s ..\lbDMF2XAF\*.pfx >> images.txt
