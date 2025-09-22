package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.path.filepath.Filepath.T_lazybuf_asInterface) class T_lazybuf_static_extension {
    @:keep
    @:tdfield
    static public function _string( _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf>):go.GoString {
        @:recv var _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L61"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L62"
            return ((@:checkr _b ?? throw "null pointer dereference")._volAndPath.__slice__(0, ((@:checkr _b ?? throw "null pointer dereference")._volLen + (@:checkr _b ?? throw "null pointer dereference")._w : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L64"
        return (((@:checkr _b ?? throw "null pointer dereference")._volAndPath.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._volLen) : go.GoString) + (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _prepend( _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf>, _prefix:haxe.Rest<go.GoUInt8>):Void {
        var _prefix = new go.Slice<go.GoUInt8>(_prefix.length, 0, ..._prefix);
        @:recv var _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._buf = (_prefix.__append__(...((@:checkr _b ?? throw "null pointer dereference")._buf : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        (@:checkr _b ?? throw "null pointer dereference")._w = ((@:checkr _b ?? throw "null pointer dereference")._w + ((_prefix.length)) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _append( _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf>, _c:go.GoUInt8):Void {
        @:recv var _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L43"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L44"
            if ((((@:checkr _b ?? throw "null pointer dereference")._w < ((@:checkr _b ?? throw "null pointer dereference")._path.length) : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._path[((@:checkr _b ?? throw "null pointer dereference")._w : go.GoInt)] == _c) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L45"
                (@:checkr _b ?? throw "null pointer dereference")._w++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L46"
                return;
            };
            (@:checkr _b ?? throw "null pointer dereference")._buf = (new go.Slice<go.GoUInt8>(((@:checkr _b ?? throw "null pointer dereference")._path.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L49"
            (@:checkr _b ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._path.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._w) : go.GoString));
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._w : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L52"
        (@:checkr _b ?? throw "null pointer dereference")._w++;
    }
    @:keep
    @:tdfield
    static public function _index( _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf>, _i:go.GoInt):go.GoUInt8 {
        @:recv var _b:go.Ref<go._internal.path.filepath.Filepath_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L36"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L37"
            return (@:checkr _b ?? throw "null pointer dereference")._buf[(_i : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L39"
        return (@:checkr _b ?? throw "null pointer dereference")._path[(_i : go.GoInt)];
    }
}
