package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _glob(_fs:go._internal.io.fs.Fs_fs.FS, _dir:go.GoString, _pattern:go.GoString, _matches:go.Slice<go.GoString>):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var _m = (null : go.Slice<go.GoString>), _e = (null : go.Error);
        _m = _matches;
        var __tmp__ = go._internal.io.fs.Fs_readdir.readDir(_fs, _dir?.__copy__()), _infos:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L102"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L103"
            return { _0 : _m, _1 : _e };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L106"
        if (_infos != null) for (__0 => _info in _infos) {
            var _n = (_info.name()?.__copy__() : go.GoString);
            var __tmp__ = go._internal.path.Path_match.match(_pattern?.__copy__(), _n?.__copy__()), _matched:Bool = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L109"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L110"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } = { _0 : _m, _1 : _err };
                    _m = __tmp__._0;
                    _e = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L112"
            if (_matched) {
                _m = (_m.__append__(go._internal.path.Path_join.join(_dir?.__copy__(), _n?.__copy__())?.__copy__()) : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L116"
        return { _0 : _m, _1 : _e };
    }
