package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _appendFlush(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L150"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (@:checkr _rb ?? throw "null pointer dereference")._nrune : Bool)) {
                var _start = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)]._pos : go.GoUInt8);
var _end = (_start + (@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)]._size : go.GoUInt8);
(@:checkr _rb ?? throw "null pointer dereference")._out = ((@:checkr _rb ?? throw "null pointer dereference")._out.__append__(...(((@:checkr _rb ?? throw "null pointer dereference")._byte.__slice__(_start, _end) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L155"
        return true;
    }
