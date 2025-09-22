package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:allow(go._internal.io.fs.Fs.FileMode_asInterface) class FileMode_static_extension {
    @:keep
    @:tdfield
    static public function type( _m:go._internal.io.fs.Fs_filemode.FileMode):go._internal.io.fs.Fs_filemode.FileMode {
        @:recv var _m:go._internal.io.fs.Fs_filemode.FileMode = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L240"
        return (_m & (-1893203968u32 : go._internal.io.fs.Fs_filemode.FileMode) : go._internal.io.fs.Fs_filemode.FileMode);
    }
    @:keep
    @:tdfield
    static public function perm( _m:go._internal.io.fs.Fs_filemode.FileMode):go._internal.io.fs.Fs_filemode.FileMode {
        @:recv var _m:go._internal.io.fs.Fs_filemode.FileMode = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L235"
        return (_m & (511u32 : go._internal.io.fs.Fs_filemode.FileMode) : go._internal.io.fs.Fs_filemode.FileMode);
    }
    @:keep
    @:tdfield
    static public function isRegular( _m:go._internal.io.fs.Fs_filemode.FileMode):Bool {
        @:recv var _m:go._internal.io.fs.Fs_filemode.FileMode = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L230"
        return (_m & (-1893203968u32 : go._internal.io.fs.Fs_filemode.FileMode) : go._internal.io.fs.Fs_filemode.FileMode) == ((0u32 : go._internal.io.fs.Fs_filemode.FileMode));
    }
    @:keep
    @:tdfield
    static public function isDir( _m:go._internal.io.fs.Fs_filemode.FileMode):Bool {
        @:recv var _m:go._internal.io.fs.Fs_filemode.FileMode = _m;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L224"
        return (_m & (-2147483648u32 : go._internal.io.fs.Fs_filemode.FileMode) : go._internal.io.fs.Fs_filemode.FileMode) != ((0u32 : go._internal.io.fs.Fs_filemode.FileMode));
    }
    @:keep
    @:tdfield
    static public function string( _m:go._internal.io.fs.Fs_filemode.FileMode):go.GoString {
        @:recv var _m:go._internal.io.fs.Fs_filemode.FileMode = _m;
        {};
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        var _w = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L199"
        if (("dalTLDpSugct?" : go.GoString) != null) for (_i => _c in ("dalTLDpSugct?" : go.GoString)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L200"
            if ((_m & (((1u32 : go._internal.io.fs.Fs_filemode.FileMode) << (((31 : go.GoInt) - _i : go.GoInt) : go.GoUInt) : go._internal.io.fs.Fs_filemode.FileMode)) : go._internal.io.fs.Fs_filemode.FileMode) != ((0u32 : go._internal.io.fs.Fs_filemode.FileMode))) {
                _buf[(_w : go.GoInt)] = (_c : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L202"
                _w++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L205"
        if (_w == ((0 : go.GoInt))) {
            _buf[(_w : go.GoInt)] = (45 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L207"
            _w++;
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L210"
        if (("rwxrwxrwx" : go.GoString) != null) for (_i => _c in ("rwxrwxrwx" : go.GoString)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L211"
            if ((_m & (((1u32 : go._internal.io.fs.Fs_filemode.FileMode) << (((8 : go.GoInt) - _i : go.GoInt) : go.GoUInt) : go._internal.io.fs.Fs_filemode.FileMode)) : go._internal.io.fs.Fs_filemode.FileMode) != ((0u32 : go._internal.io.fs.Fs_filemode.FileMode))) {
                _buf[(_w : go.GoInt)] = (_c : go.GoUInt8);
            } else {
                _buf[(_w : go.GoInt)] = (45 : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L216"
            _w++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L218"
        return ((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
}
