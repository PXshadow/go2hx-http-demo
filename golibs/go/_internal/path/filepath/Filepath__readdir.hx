package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _readDir(_dirname:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        var __tmp__ = go._internal.os.Os_open.open(_dirname?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L599"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L600"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : _err };
        };
        var __tmp__ = _f.readDir((-1 : go.GoInt)), _dirs:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L603"
        _f.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L604"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L605"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L607"
        go._internal.sort.Sort_slice.slice(new go.AnyInterface(_dirs, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_direntrydotdirentry.__type__godot_internaldotiodotfsdotFs_direntrydotDirEntry }))), function(_i:go.GoInt, _j:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L607"
            return (_dirs[(_i : go.GoInt)].name() < _dirs[(_j : go.GoInt)].name() : Bool);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L608"
        return { _0 : _dirs, _1 : (null : go.Error) };
    }
