package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function readFile(_fsys:go._internal.io.fs.Fs_fs.FS, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L33"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _fsys;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fsdotfs.__type__godot_internaldotiodotfsdotFs_fsdotFS)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readfilefsdotreadfilefs.__type__godot_internaldotiodotfsdotFs_readfilefsdotReadFileFS) : go._internal.io.fs.Fs_readfilefs.ReadFileFS), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.io.fs.Fs_readfilefs.ReadFileFS), _1 : false };
                }, _fsys = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L34"
                    return _fsys.readFile(_name?.__copy__());
                };
            };
            var __tmp__ = _fsys.open(_name?.__copy__()), _file:go._internal.io.fs.Fs_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L38"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L39"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            {
                final __f__ = _file.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _size:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L44"
            {
                var __tmp__ = _file.stat(), _info:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    var _size64 = (_info.size() : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L46"
                    if (((_size64 : go.GoInt) : go.GoInt64) == (_size64)) {
                        _size = (_size64 : go.GoInt);
                    };
                };
            };
            var _data = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (_size + (1 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L52"
            while (true) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L53"
                if (((_data.length) >= _data.capacity : Bool)) {
                    var _d = ((_data.__slice__(0, _data.capacity) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    _data = (_d.__slice__(0, (_data.length)) : go.Slice<go.GoUInt8>);
                };
                var __tmp__ = _file.read((_data.__slice__((_data.length), _data.capacity) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                _data = (_data.__slice__(0, ((_data.length) + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L59"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L60"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        _err = (null : go.Error);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readfile.go#L63"
                    {
                        final __ret__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : _data, _1 : _err };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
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
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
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
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            };
        };
    }
