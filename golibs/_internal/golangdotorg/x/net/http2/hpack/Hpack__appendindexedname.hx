package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendIndexedName(_dst:go.Slice<go.GoUInt8>, _f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField, _i:go.GoUInt64, _indexing:Bool):go.Slice<go.GoUInt8> {
        var _first = (_dst.length : go.GoInt);
        var _n:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L176"
        if (_indexing) {
            _n = (6 : go.GoUInt8);
        } else {
            _n = (4 : go.GoUInt8);
        };
        _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendvarint._appendVarInt(_dst, _n, _i);
        _dst[(_first : go.GoInt)] = (_dst[(_first : go.GoInt)] | (_internal.golangdotorg.x.net.http2.hpack.Hpack__encodetypebyte._encodeTypeByte(_indexing, _f.sensitive)) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L183"
        return _internal.golangdotorg.x.net.http2.hpack.Hpack__appendhpackstring._appendHpackString(_dst, _f.value?.__copy__());
    }
