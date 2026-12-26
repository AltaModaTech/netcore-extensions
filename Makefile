all: test 


test: build
	dotnet test ./Test.AMT.Extensions.Linq
	dotnet test ./Test.AMT.Extensions.Logging
	dotnet test ./Test.AMT.Extensions.System


build: 
	dotnet build


cover: build
	dotnet test --project ./Test.AMT.Extensions.Linq --no-build \
		--coverlet --coverlet-output-format opencover 
	dotnet test --project ./Test.AMT.Extensions.Logging --no-build \
		--coverlet --coverlet-output-format opencover 
	dotnet test --project ./Test.AMT.Extensions.System --no-build \
		--coverlet --coverlet-output-format opencover 

## Add this line for per-module dir layout, e.g., 'net10.0_arm64' and update cover-report accordingly
#		--results-directory Coverage/Raw --results-directory-layout per-module

cover-report:
	dotnet reportgenerator  "-reports:**/coverage.opencover*.xml" "-targetdir:Coverage"


clean:
	dotnet clean


clean-all: clean
	@echo "### Remove all NuPkg files"
	find . -iname "*.nupkg" -exec rm {} \;
	@echo "### Remove code coverage report"
	rm -fr ./Coverage
	@echo "### Remove test results, including codecov outputs"
	rm -fr ./TestResults
	@echo "### Remove bin and obj dirs"
	find . -type d -name "bin" -prune -exec rm -r {} \;
	find . -type d -name "obj" -prune -exec rm -r {} \;
	