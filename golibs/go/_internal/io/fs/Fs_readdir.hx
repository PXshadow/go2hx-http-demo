package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function readDir(_fsys:go._internal.io.fs.Fs_fs.FS, _name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L29"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _fsys;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fsdotfs.__type__godot_internaldotiodotfsdotFs_fsdotFS)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readdirfsdotreaddirfs.__type__godot_internaldotiodotfsdotFs_readdirfsdotReadDirFS) : go._internal.io.fs.Fs_readdirfs.ReadDirFS), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.io.fs.Fs_readdirfs.ReadDirFS), _1 : false };
                }, _fsys = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L30"
                    return _fsys.readDir(_name?.__copy__());
                };
            };
            var __tmp__ = _fsys.open(_name?.__copy__()), _file:go._internal.io.fs.Fs_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L34"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L35"
                return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : _err };
            };
            {
                final __f__ = _file.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _file;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filedotfile.__type__godot_internaldotiodotfsdotFs_filedotFile)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readdirfiledotreaddirfile.__type__godot_internaldotiodotfsdotFs_readdirfiledotReadDirFile) : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : false };
            }, _dir = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L40"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L41"
                {
                    final __ret__:{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } = { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("readdir" : go.GoString), path : _name?.__copy__(), err : go._internal.errors.Errors_new_.new_(("not implemented" : go.GoString)) } : go._internal.io.fs.Fs_patherror.PathError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) : go.Ref<go._internal.io.fs.Fs_patherror.PathError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var __tmp__ = _dir.readDir((-1 : go.GoInt)), _list:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L45"
            go._internal.sort.Sort_slice.slice(new go.AnyInterface(_list, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_direntrydotdirentry.__type__godot_internaldotiodotfsdotFs_direntrydotDirEntry }))), function(_i:go.GoInt, _j:go.GoInt):Bool {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L45"
                return (_list[(_i : go.GoInt)].name() < _list[(_j : go.GoInt)].name() : Bool);
            });
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L46"
            {
                final __ret__:{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } = { _0 : _list, _1 : _err };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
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
                return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : (null : go.Error) };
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
                return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : (null : go.Error) };
            };
        };
    }
