package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _cmpNormalBytes(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>):Bool {
        var _b = (@:checkr _rb ?? throw "null pointer dereference")._out;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L94"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (@:checkr _rb ?? throw "null pointer dereference")._nrune : Bool)) {
                var _info = ((@:checkr _rb ?? throw "null pointer dereference")._rune[(_i : go.GoInt)] : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L96"
                if (((_info._size : go.GoInt) > (_b.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L97"
                    return false;
                };
var _p = (_info._pos : go.GoUInt8);
var _pe = (_p + _info._size : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L101"
                while ((_p < _pe : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L102"
                    if (_b[(0 : go.GoInt)] != ((@:checkr _rb ?? throw "null pointer dereference")._byte[(_p : go.GoInt)])) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L103"
                        return false;
                    };
_b = (_b.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
                    _p++;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L108"
        return true;
    }
