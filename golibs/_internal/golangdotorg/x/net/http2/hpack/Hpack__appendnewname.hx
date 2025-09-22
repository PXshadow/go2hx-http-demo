package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendNewName(_dst:go.Slice<go.GoUInt8>, _f:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField, _indexing:Bool):go.Slice<go.GoUInt8> {
        _dst = (_dst.__append__(_internal.golangdotorg.x.net.http2.hpack.Hpack__encodetypebyte._encodeTypeByte(_indexing, _f.sensitive)) : go.Slice<go.GoUInt8>);
        _dst = _internal.golangdotorg.x.net.http2.hpack.Hpack__appendhpackstring._appendHpackString(_dst, _f.name?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L163"
        return _internal.golangdotorg.x.net.http2.hpack.Hpack__appendhpackstring._appendHpackString(_dst, _f.value?.__copy__());
    }
