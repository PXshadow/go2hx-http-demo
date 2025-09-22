package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _globWithLimit(_fsys:go._internal.io.fs.Fs_fs.FS, _pattern:go.GoString, _depth:go.GoInt):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var _matches = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L41"
        if ((_depth > (10000 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L42"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go._internal.path.Path_errbadpattern.errBadPattern };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L44"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _fsys;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fsdotfs.__type__godot_internaldotiodotfsdotFs_fsdotFS)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_globfsdotglobfs.__type__godot_internaldotiodotfsdotFs_globfsdotGlobFS) : go._internal.io.fs.Fs_globfs.GlobFS), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.fs.Fs_globfs.GlobFS), _1 : false };
            }, _fsys = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L45"
                return ({
                    @:explicitConversion final __tmp__ = _fsys.glob(_pattern?.__copy__());
                    { _0 : __tmp__._0, _1 : __tmp__._1 };
                });
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L49"
        {
            var __tmp__ = go._internal.path.Path_match.match(_pattern?.__copy__(), (go.Go.str() : go.GoString)?.__copy__()), __0:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L50"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : _err };
                    _matches = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L52"
        if (!go._internal.io.fs.Fs__hasmeta._hasMeta(_pattern?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L53"
            {
                {
                    var __tmp__ = go._internal.io.fs.Fs_stat.stat(_fsys, _pattern?.__copy__());
                    _err = @:tmpset0 __tmp__._1;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L54"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : (null : go.Error) };
                        _matches = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L56"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (new go.Slice<go.GoString>(1, 1, ...[_pattern?.__copy__()]).__setString__() : go.Slice<go.GoString>), _1 : (null : go.Error) };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.path.Path_split.split(_pattern?.__copy__()), _dir:go.GoString = __tmp__._0, _file:go.GoString = __tmp__._1;
        _dir = go._internal.io.fs.Fs__cleanglobpath._cleanGlobPath(_dir?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L62"
        if (!go._internal.io.fs.Fs__hasmeta._hasMeta(_dir?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L63"
            return ({
                @:explicitConversion final __tmp__ = go._internal.io.fs.Fs__glob._glob(_fsys, _dir?.__copy__(), _file?.__copy__(), (null : go.Slice<go.GoString>));
                { _0 : __tmp__._0, _1 : __tmp__._1 };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L67"
        if (_dir == (_pattern)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L68"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : go._internal.path.Path_errbadpattern.errBadPattern };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _m:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        {
            var __tmp__ = go._internal.io.fs.Fs__globwithlimit._globWithLimit(_fsys, _dir?.__copy__(), (_depth + (1 : go.GoInt) : go.GoInt));
            _m = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L73"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L74"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : (null : go.Slice<go.GoString>), _1 : _err };
                _matches = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L76"
        if (_m != null) for (__1 => _d in _m) {
            {
                var __tmp__ = go._internal.io.fs.Fs__glob._glob(_fsys, _d?.__copy__(), _file?.__copy__(), _matches);
                _matches = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L78"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L79"
                return { _0 : _matches, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L82"
        return { _0 : _matches, _1 : _err };
    }
