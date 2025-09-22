package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:allow(go._internal.io.fs.Fs.T_subFS_asInterface) class T_subFS_static_extension {
    @:keep
    @:tdfield
    static public function sub( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L130"
        if (_dir == (("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L131"
            return { _0 : go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_subfsdott_subfs.__type__godot_internaldotiodotfsdotFs_t_subfsdotT_subFS })), _1 : (null : go.Error) };
        };
        var __tmp__ = _f._fullName(("sub" : go.GoString), _dir?.__copy__()), _full:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L134"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L135"
            return { _0 : (null : go._internal.io.fs.Fs_fs.FS), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L137"
        return { _0 : go.Go.asInterface((go.Go.setRef((new go._internal.io.fs.Fs_t_subfs.T_subFS((@:checkr _f ?? throw "null pointer dereference")._fsys, _full?.__copy__()) : go._internal.io.fs.Fs_t_subfs.T_subFS), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_subfsdott_subfs.__type__godot_internaldotiodotfsdotFs_t_subfsdotT_subFS })) : go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_subfsdott_subfs.__type__godot_internaldotiodotfsdotFs_t_subfsdotT_subFS })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function glob( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L110"
        {
            var __tmp__ = go._internal.path.Path_match.match(_pattern?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()), __0:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L111"
                return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L113"
        if (_pattern == (("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L114"
            return { _0 : (new go.Slice<go.GoString>(1, 1, ...[("." : go.GoString)]).__setString__() : go.Slice<go.GoString>), _1 : (null : go.Error) };
        };
        var _full = ((((@:checkr _f ?? throw "null pointer dereference")._dir + ("/" : go.GoString)?.__copy__() : go.GoString) + _pattern?.__copy__() : go.GoString)?.__copy__() : go.GoString);
        var __tmp__ = go._internal.io.fs.Fs_glob.glob((@:checkr _f ?? throw "null pointer dereference")._fsys, _full?.__copy__()), _list:go.Slice<go.GoString> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L119"
        if (_list != null) for (_i => _name in _list) {
            var __tmp__ = _f._shorten(_name?.__copy__()), _name:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L121"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L122"
                return { _0 : (null : go.Slice<go.GoString>), _1 : go._internal.errors.Errors_new_.new_((((("invalid result from inner fsys Glob: " : go.GoString) + _name?.__copy__() : go.GoString) + (" not in " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _f ?? throw "null pointer dereference")._dir?.__copy__() : go.GoString)?.__copy__()) };
            };
            _list[(_i : go.GoInt)] = _name?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L126"
        return { _0 : _list, _1 : _f._fixErr(_err) };
    }
    @:keep
    @:tdfield
    static public function readFile( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        var __tmp__ = _f._fullName(("read" : go.GoString), _name?.__copy__()), _full:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L101"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L102"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        var __tmp__ = go._internal.io.fs.Fs_readfile.readFile((@:checkr _f ?? throw "null pointer dereference")._fsys, _full?.__copy__()), _data:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L105"
        return { _0 : _data, _1 : _f._fixErr(_err) };
    }
    @:keep
    @:tdfield
    static public function readDir( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        var __tmp__ = _f._fullName(("read" : go.GoString), _name?.__copy__()), _full:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L92"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L93"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : _err };
        };
        var __tmp__ = go._internal.io.fs.Fs_readdir.readDir((@:checkr _f ?? throw "null pointer dereference")._fsys, _full?.__copy__()), _dir:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L96"
        return { _0 : _dir, _1 : _f._fixErr(_err) };
    }
    @:keep
    @:tdfield
    static public function open( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        var __tmp__ = _f._fullName(("open" : go.GoString), _name?.__copy__()), _full:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L83"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L84"
            return { _0 : (null : go._internal.io.fs.Fs_file.File), _1 : _err };
        };
        var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._fsys.open(_full?.__copy__()), _file:go._internal.io.fs.Fs_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L87"
        return { _0 : _file, _1 : _f._fixErr(_err) };
    }
    @:keep
    @:tdfield
    static public function _fixErr( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _err:go.Error):go.Error {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L73"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) : go.Ref<go._internal.io.fs.Fs_patherror.PathError>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.io.fs.Fs_patherror.PathError>), _1 : false };
            }, _e = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L74"
                {
                    var __tmp__ = _f._shorten((@:checkr _e ?? throw "null pointer dereference").path?.__copy__()), _short:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        (@:checkr _e ?? throw "null pointer dereference").path = _short?.__copy__();
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L78"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _shorten( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _name:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        var _rel = ("" : go.GoString), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L62"
        if (_name == ((@:checkr _f ?? throw "null pointer dereference")._dir)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L63"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : ("." : go.GoString), _1 : true };
                _rel = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L65"
        if (((((_name.length) >= (((@:checkr _f ?? throw "null pointer dereference")._dir.length) + (2 : go.GoInt) : go.GoInt) : Bool) && _name[((@:checkr _f ?? throw "null pointer dereference")._dir.length : go.GoInt)] == ((47 : go.GoUInt8)) : Bool) && ((_name.__slice__(0, ((@:checkr _f ?? throw "null pointer dereference")._dir.length)) : go.GoString) == (@:checkr _f ?? throw "null pointer dereference")._dir) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L66"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (_name.__slice__((((@:checkr _f ?? throw "null pointer dereference")._dir.length) + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _1 : true };
                _rel = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L68"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
            _rel = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _fullName( _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>, _op:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _f:go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L54"
        if (!go._internal.io.fs.Fs_validpath.validPath(_name?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L55"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : go.Go.asInterface((go.Go.setRef(({ op : _op?.__copy__(), path : _name?.__copy__(), err : go._internal.errors.Errors_new_.new_(("invalid name" : go.GoString)) } : go._internal.io.fs.Fs_patherror.PathError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) : go.Ref<go._internal.io.fs.Fs_patherror.PathError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L57"
        return { _0 : go._internal.path.Path_join.join((@:checkr _f ?? throw "null pointer dereference")._dir?.__copy__(), _name?.__copy__())?.__copy__(), _1 : (null : go.Error) };
    }
}
