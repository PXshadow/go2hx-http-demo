package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _flushTransform(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L44"
        if ((((@:checkr _rb ?? throw "null pointer dereference")._out.length) < ((@:checkr _rb ?? throw "null pointer dereference")._nrune * (4 : go.GoInt) : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L45"
            return false;
        };
        (@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__slice__(_rb._flushCopy((@:checkr _rb ?? throw "null pointer dereference")._out)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/transform.go#L48"
        return true;
    }
