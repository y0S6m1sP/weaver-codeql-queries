# Weaver CodeQL queries

### How to use

1. clone https://github.com/y0S6m1sP/weaver
2. Copy all queries under the `/queries` folder (except `*.yml` files) and put them into `weaver/composeApp/src/jvmMain/resources/scripts/reachability`.

### Run the test

1. download dependnecy
```shell
mvn -f dependencies/pom.xml dependency:copy-dependencies
``` 

2. point to specific version
```shell
python3 test_options.py
```

3. start testing
```shell
codeql test run --additional-packs=./queries --threads=0 -M 8000 tests
```
