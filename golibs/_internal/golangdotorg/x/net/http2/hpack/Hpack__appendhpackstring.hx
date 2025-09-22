package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendHpackString(_dst:go.Slice<go.GoUInt8>, _s:go.GoString):go.Slice<go.GoUInt8> {
        var _huffmanLength = (_internal.golangdotorg.x.net.http2.hpack.Hpack_huffmanencodelength.huffmanEncodeLength(_s?.__copy__()) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L220"
        if ((_huffmanLength < (_s.length : go.GoUInt64) : Bool)) {
            var _first = (_dst.length : go.GoInt);
            _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendvarint._appendVarInt(_dst, (7 : go.GoUInt8), _huffmanLength);
            _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack_appendhuffmanstring.appendHuffmanString(_dst, _s?.__copy__());
            _dst[(_first : go.GoInt)] = (_dst[(_first : go.GoInt)] | ((128 : go.GoUInt8)) : go.GoUInt8);
        } else {
            _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendvarint._appendVarInt(_dst, (7 : go.GoUInt8), (_s.length : go.GoUInt64));
            _dst = (_dst.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L229"
        return _dst;
    }
