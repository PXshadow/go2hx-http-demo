package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function _parseHexUint(_v:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt64; var _1 : go.Error; } {
        var _n = (0 : go.GoUInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L244"
        if (_v != null) for (_i => _b in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L245"
            if ((((48 : go.GoUInt8) <= _b : Bool) && (_b <= (57 : go.GoUInt8) : Bool) : Bool)) {
                _b = (_b - (48 : go.GoUInt8) : go.GoUInt8);
            } else if ((((97 : go.GoUInt8) <= _b : Bool) && (_b <= (102 : go.GoUInt8) : Bool) : Bool)) {
                _b = ((_b - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
            } else if ((((65 : go.GoUInt8) <= _b : Bool) && (_b <= (70 : go.GoUInt8) : Bool) : Bool)) {
                _b = ((_b - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L253"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : go._internal.errors.Errors_new_.new_(("invalid byte in chunk length" : go.GoString)) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L255"
            if (_i == ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L256"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : go._internal.errors.Errors_new_.new_(("http chunk length too large" : go.GoString)) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            _n = (_n << ((4i64 : go.GoUInt64)) : go.GoUInt64);
            _n = (_n | ((_b : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L261"
        return { _0 : _n, _1 : _err };
    }
