package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendIndexed(_dst:go.Slice<go.GoUInt8>, _i:go.GoUInt64):go.Slice<go.GoUInt8> {
        var _first = (_dst.length : go.GoInt);
        _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendvarint._appendVarInt(_dst, (7 : go.GoUInt8), _i);
        _dst[(_first : go.GoInt)] = (_dst[(_first : go.GoInt)] | ((128 : go.GoUInt8)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L150"
        return _dst;
    }
