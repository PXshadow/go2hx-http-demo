package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendTableSize(_dst:go.Slice<go.GoUInt8>, _v:go.GoUInt32):go.Slice<go.GoUInt8> {
        var _first = (_dst.length : go.GoInt);
        _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendvarint._appendVarInt(_dst, (5 : go.GoUInt8), (_v : go.GoUInt64));
        _dst[(_first : go.GoInt)] = (_dst[(_first : go.GoInt)] | ((32 : go.GoUInt8)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L192"
        return _dst;
    }
