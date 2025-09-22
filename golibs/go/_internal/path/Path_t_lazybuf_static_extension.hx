package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(go._internal.path.Path.T_lazybuf_asInterface) class T_lazybuf_static_extension {
    @:keep
    @:tdfield
    static public function _string( _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf>):go.GoString {
        @:recv var _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L45"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L46"
            return ((@:checkr _b ?? throw "null pointer dereference")._s.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._w) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L48"
        return (((@:checkr _b ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _append( _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf>, _c:go.GoUInt8):Void {
        @:recv var _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L32"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L33"
            if ((((@:checkr _b ?? throw "null pointer dereference")._w < ((@:checkr _b ?? throw "null pointer dereference")._s.length) : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._s[((@:checkr _b ?? throw "null pointer dereference")._w : go.GoInt)] == _c) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L34"
                (@:checkr _b ?? throw "null pointer dereference")._w++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L35"
                return;
            };
            (@:checkr _b ?? throw "null pointer dereference")._buf = (new go.Slice<go.GoUInt8>(((@:checkr _b ?? throw "null pointer dereference")._s.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L38"
            (@:checkr _b ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._s.__slice__(0, (@:checkr _b ?? throw "null pointer dereference")._w) : go.GoString));
        };
        (@:checkr _b ?? throw "null pointer dereference")._buf[((@:checkr _b ?? throw "null pointer dereference")._w : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L41"
        (@:checkr _b ?? throw "null pointer dereference")._w++;
    }
    @:keep
    @:tdfield
    static public function _index( _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf>, _i:go.GoInt):go.GoUInt8 {
        @:recv var _b:go.Ref<go._internal.path.Path_t_lazybuf.T_lazybuf> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L25"
        if ((@:checkr _b ?? throw "null pointer dereference")._buf != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L26"
            return (@:checkr _b ?? throw "null pointer dereference")._buf[(_i : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L28"
        return (@:checkr _b ?? throw "null pointer dereference")._s[(_i : go.GoInt)];
    }
}
