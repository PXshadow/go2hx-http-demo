package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function huffmanEncodeLength(_s:go.GoString):go.GoUInt64 {
        var _n = ((0i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L222"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                _n = (_n + ((_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodelen._huffmanCodeLen[(_s[(_i : go.GoInt)] : go.GoInt)] : go.GoUInt64)) : go.GoUInt64);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L225"
        return (((_n + (7i64 : go.GoUInt64) : go.GoUInt64)) / (8i64 : go.GoUInt64) : go.GoUInt64);
    }
