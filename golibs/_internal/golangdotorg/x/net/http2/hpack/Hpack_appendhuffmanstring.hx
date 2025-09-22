package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function appendHuffmanString(_dst:go.Slice<go.GoUInt8>, _s:go.GoString):go.Slice<go.GoUInt8> {
        var _x:go.GoUInt64 = (0 : go.GoUInt64), _n:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L178"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
_n = (_n + ((_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodelen._huffmanCodeLen[(_c : go.GoInt)] : go.GoUInt)) : go.GoUInt);
_x = (_x << ((_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodelen._huffmanCodeLen[(_c : go.GoInt)] % (64 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt64);
_x = (_x | ((_internal.golangdotorg.x.net.http2.hpack.Hpack__huffmancodes._huffmanCodes[(_c : go.GoInt)] : go.GoUInt64)) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L183"
                if ((_n >= (32u32 : go.GoUInt) : Bool)) {
                    _n = (_n % ((32u32 : go.GoUInt)) : go.GoUInt);
                    var _y = ((_x >> _n : go.GoUInt64) : go.GoUInt32);
                    _dst = (_dst.__append__(((_y >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_y >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_y >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_y : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L190"
        {
            var _over = (_n % (8u32 : go.GoUInt) : go.GoUInt);
            if ((_over > (0u32 : go.GoUInt) : Bool)) {
                {};
                var _pad = ((8u32 : go.GoUInt) - _over : go.GoUInt);
                _x = (((_x << _pad : go.GoUInt64)) | (((255i64 : go.GoUInt64) >> _over : go.GoUInt64)) : go.GoUInt64);
                _n = (_n + (_pad) : go.GoUInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L201"
        {
            final __value__ = (_n / (8u32 : go.GoUInt) : go.GoUInt);
            if (__value__ == ((0u32 : go.GoUInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L203"
                return _dst;
            } else if (__value__ == ((1u32 : go.GoUInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L205"
                return (_dst.__append__((_x : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((2u32 : go.GoUInt))) {
                var _y = (_x : go.GoUInt16);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L208"
                return (_dst.__append__(((_y >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8), (_y : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((3u32 : go.GoUInt))) {
                var _y = ((_x >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt16);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L211"
                return (_dst.__append__(((_y >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8), (_y : go.GoUInt8), (_x : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
        };
        var _y = (_x : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L215"
        return (_dst.__append__(((_y >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_y >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_y >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_y : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
