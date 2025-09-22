package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(_internal.golangdotorg.x.text.transform.Transform.T_link_asInterface) class T_link_static_extension {
    @:keep
    @:tdfield
    static public function _dst( _l:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>):go.Slice<go.GoUInt8> {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L374"
        return ((@:checkr _l ?? throw "null pointer dereference")._b.__slice__((@:checkr _l ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _src( _l:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>):go.Slice<go.GoUInt8> {
        @:recv var _l:go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L370"
        return ((@:checkr _l ?? throw "null pointer dereference")._b.__slice__((@:checkr _l ?? throw "null pointer dereference")._p, (@:checkr _l ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>);
    }
}
