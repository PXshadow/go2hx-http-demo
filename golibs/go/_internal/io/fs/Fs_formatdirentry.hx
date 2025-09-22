package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function formatDirEntry(_dir:go._internal.io.fs.Fs_direntry.DirEntry):go.GoString {
        var _name = (_dir.name()?.__copy__() : go.GoString);
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((5 : go.GoInt) + (_name.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _mode = ((_dir.type().string() : go.GoString)?.__copy__() : go.GoString);
        _mode = (_mode.__slice__(0, ((_mode.length) - (9 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        _b = (_b.__append__(...(_mode : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...(_name : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L72"
        if (_dir.isDir()) {
            _b = (_b.__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L75"
        return (_b : go.GoString)?.__copy__();
    }
