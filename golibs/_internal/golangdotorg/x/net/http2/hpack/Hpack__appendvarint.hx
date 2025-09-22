package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _appendVarInt(_dst:go.Slice<go.GoUInt8>, _n:go.GoUInt8, _i:go.GoUInt64):go.Slice<go.GoUInt8> {
        var _k = (((((1i64 : go.GoUInt64) << _n : go.GoUInt64)) - (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L202"
        if ((_i < _k : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L203"
            return (_dst.__append__((_i : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        _dst = (_dst.__append__((_k : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        _i = (_i - (_k) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L207"
        while ((_i >= (128i64 : go.GoUInt64) : Bool)) {
            _dst = (_dst.__append__((((128i64 : go.GoUInt64) | ((_i & (127i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _i = (_i >> ((7i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L210"
        return (_dst.__append__((_i : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
