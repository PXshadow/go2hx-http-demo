package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function formatFileInfo(_info:go._internal.io.fs.Fs_fileinfo.FileInfo):go.GoString {
        var _name = (_info.name()?.__copy__() : go.GoString);
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((40 : go.GoInt) + (_name.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...((_info.mode().string() : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        var _size = (_info.size() : go.GoInt64);
        var _usize:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L25"
        if ((_size >= (0i64 : go.GoInt64) : Bool)) {
            _usize = (_size : go.GoUInt64);
        } else {
            _b = (_b.__append__((45 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _usize = (-_size : go.GoUInt64);
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(20, 20).__setNumber32__();
        var _i = (19 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L33"
        while ((_usize >= (10i64 : go.GoUInt64) : Bool)) {
            var _q = (_usize / (10i64 : go.GoUInt64) : go.GoUInt64);
            _buf[(_i : go.GoInt)] = ((((48i64 : go.GoUInt64) + _usize : go.GoUInt64) - (_q * (10i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L36"
            _i--;
            _usize = _q;
        };
        _buf[(_i : go.GoInt)] = (((48i64 : go.GoUInt64) + _usize : go.GoUInt64) : go.GoUInt8);
        _b = (_b.__append__(...((_buf.__slice__(_i) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...(_info.modTime().format(("2006-01-02 15:04:05" : go.GoString)) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _b = (_b.__append__(...(_name : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L47"
        if (_info.isDir()) {
            _b = (_b.__append__((47 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/format.go#L51"
        return (_b : go.GoString)?.__copy__();
    }
