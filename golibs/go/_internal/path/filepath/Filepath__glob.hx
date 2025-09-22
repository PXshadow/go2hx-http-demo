package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _glob(_dir:go.GoString, _pattern:go.GoString, _matches:go.Slice<go.GoString>):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _m = (null : go.Slice<go.GoString>), _e = (null : go.Error);
        try {
            _m = _matches;
            var __tmp__ = go._internal.os.Os_stat.stat(_dir?.__copy__()), _fi:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L334"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L335"
                return { _0 : _m, _1 : _e };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L337"
            if (!_fi.isDir()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L338"
                return { _0 : _m, _1 : _e };
            };
            var __tmp__ = go._internal.os.Os_open.open(_dir?.__copy__()), _d:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L341"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L342"
                return { _0 : _m, _1 : _e };
            };
            {
                final __f__ = _d.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _d.readdirnames((-1 : go.GoInt)), _names:go.Slice<go.GoString> = __tmp__._0, __0:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L347"
            go._internal.sort.Sort_strings.strings(_names);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L349"
            if (_names != null) for (__1 => _n in _names) {
                var __tmp__ = go._internal.path.filepath.Filepath_match.match(_pattern?.__copy__(), _n?.__copy__()), _matched:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L351"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L352"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : _m, _1 : _err };
                            _m = __tmp__._0;
                            _e = __tmp__._1;
                            __tmp__;
                        };
                        _m = __ret__._0;
                        _e = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L354"
                if (_matched) {
                    _m = (_m.__append__(go._internal.path.filepath.Filepath_join.join(_dir?.__copy__(), _n?.__copy__())?.__copy__()) : go.Slice<go.GoString>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/match.go#L358"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return { _0 : _m, _1 : _e };
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : _m, _1 : _e };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : _m, _1 : _e };
            };
        };
    }
