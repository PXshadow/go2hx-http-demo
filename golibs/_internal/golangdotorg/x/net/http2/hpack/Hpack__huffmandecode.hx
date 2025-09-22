package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _huffmanDecode(_buf:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, _maxLen:go.GoInt, _v:go.Slice<go.GoUInt8>):go.Error {
        var _rootHuffmanNode = _internal.golangdotorg.x.net.http2.hpack.Hpack__getroothuffmannode._getRootHuffmanNode();
        var _n = _rootHuffmanNode;
        var __tv0 = ((0u32 : go.GoUInt) : go.GoUInt), __tv1 = ((0 : go.GoUInt8) : go.GoUInt8), __tv2 = ((0 : go.GoUInt8) : go.GoUInt8);
var _sbits = __tv2, _cbits = __tv1, _cur = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L56"
        if (_v != null) for (__0 => _b in _v) {
            _cur = ((_cur << (8i64 : go.GoUInt64) : go.GoUInt) | (_b : go.GoUInt) : go.GoUInt);
            _cbits = (_cbits + ((8 : go.GoUInt8)) : go.GoUInt8);
            _sbits = (_sbits + ((8 : go.GoUInt8)) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L60"
            while ((_cbits >= (8 : go.GoUInt8) : Bool)) {
                var _idx = ((_cur >> ((_cbits - (8 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt) : go.GoUInt8);
                _n = (@:checkr _n ?? throw "null pointer dereference")._children[(_idx : go.GoInt)];
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L63"
                if (({
                    final value = _n;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L64"
                    return _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L66"
                if (({
                    final value = (@:checkr _n ?? throw "null pointer dereference")._children;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L67"
                    if (((_maxLen != (0 : go.GoInt)) && (_buf.len() == _maxLen) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L68"
                        return _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L70"
                    _buf.writeByte((@:checkr _n ?? throw "null pointer dereference")._sym);
                    _cbits = (_cbits - ((@:checkr _n ?? throw "null pointer dereference")._codeLen) : go.GoUInt8);
                    _n = _rootHuffmanNode;
                    _sbits = _cbits;
                } else {
                    _cbits = (_cbits - ((8 : go.GoUInt8)) : go.GoUInt8);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L79"
        while ((_cbits > (0 : go.GoUInt8) : Bool)) {
            _n = (@:checkr _n ?? throw "null pointer dereference")._children[(((_cur << (((8 : go.GoUInt8) - _cbits : go.GoUInt8)) : go.GoUInt) : go.GoUInt8) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L81"
            if (({
                final value = _n;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L82"
                return _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L84"
            if ((({
                final value = (@:checkr _n ?? throw "null pointer dereference")._children;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) || ((@:checkr _n ?? throw "null pointer dereference")._codeLen > _cbits : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L85"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L87"
            if (((_maxLen != (0 : go.GoInt)) && (_buf.len() == _maxLen) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L88"
                return _internal.golangdotorg.x.net.http2.hpack.Hpack_errstringlength.errStringLength;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L90"
            _buf.writeByte((@:checkr _n ?? throw "null pointer dereference")._sym);
            _cbits = (_cbits - ((@:checkr _n ?? throw "null pointer dereference")._codeLen) : go.GoUInt8);
            _n = _rootHuffmanNode;
            _sbits = _cbits;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L95"
        if ((_sbits > (7 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L98"
            return _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L100"
        {
            var _mask = ((((1u32 : go.GoUInt) << _cbits : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt) : go.GoUInt);
            if ((_cur & _mask : go.GoUInt) != (_mask)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L102"
                return _internal.golangdotorg.x.net.http2.hpack.Hpack_errinvalidhuffman.errInvalidHuffman;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/huffman.go#L105"
        return (null : go.Error);
    }
