package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _doAppendInner(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _p:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L252"
        {
            var _n = ((@:checkr _rb ?? throw "null pointer dereference")._nsrc : go.GoInt);
            while ((_p < _n : Bool)) {
                _p = _internal.golangdotorg.x.text.unicode.norm.Norm__decomposesegment._decomposeSegment(_rb, _p, true);
                _p = _internal.golangdotorg.x.text.unicode.norm.Norm__appendquick._appendQuick(_rb, _p);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L256"
        return (@:checkr _rb ?? throw "null pointer dereference")._out;
    }
