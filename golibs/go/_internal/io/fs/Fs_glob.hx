package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function glob(_fsys:go._internal.io.fs.Fs_fs.FS, _pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var _matches = (null : go.Slice<go.GoString>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L34"
        return ({
            @:explicitConversion final __tmp__ = go._internal.io.fs.Fs__globwithlimit._globWithLimit(_fsys, _pattern?.__copy__(), (0 : go.GoInt));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
