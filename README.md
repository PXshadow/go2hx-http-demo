# go2hx http demo

[![IMAGE ALT TEXT HERE](https://img.youtube.com/vi/C2aUqI7JHa8/0.jpg)](https://www.youtube.com/watch?v=C2aUqI7JHa8)

The repository contains all generated files, that normally should be excluded in order to allow easier inspection of the outputted result.
For example:
- golibs
- test.hl


## Note on generated output

By default go2hx outputs all code into ``golibs`` once completed, it will run ``golibs/hxb.hxml`` on go2hx's supported Haxe targets (as of September 2025, Eval and Hashlink)

The hxb ``go2hx.hl.zip`` will be used in place of the source code for faster completion times.


## Build from source

- [Install go2hx](https://github.com/go2hx/go2hx?tab=readme-ov-file#installation)
- Run the command below:
```sh
haxelib run go2hx net/http --rebuild --nocache
```
```sh
haxe build.hxml
```
```sh
hl test.hl
```

## TODO

- [ ] Proper shutdown ([context](https://pkg.go.dev/context))
- [ ] Timeouts for sending messages ([context](https://pkg.go.dev/context))
- [ ] Fix downloading zip or other large files getting stuck after ~300 bytes.
