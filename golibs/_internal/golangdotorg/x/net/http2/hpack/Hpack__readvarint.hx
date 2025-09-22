package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _readVarInt(_n:go.GoUInt8, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } {
        var _i = (0 : go.GoUInt64), _remain = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L443"
        if (((_n < (1 : go.GoUInt8) : Bool) || (_n > (8 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L444"
            throw new go.AnyInterface(("bad n" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L446"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L447"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _p, _2 : _internal.golangdotorg.x.net.http2.hpack.Hpack__errneedmore._errNeedMore };
                _i = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        _i = (_p[(0 : go.GoInt)] : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L450"
        if ((_n < (8 : go.GoUInt8) : Bool)) {
            _i = (_i & (((((1i64 : go.GoUInt64) << (_n : go.GoUInt64) : go.GoUInt64)) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L453"
        if ((_i < ((((1i64 : go.GoUInt64) << (_n : go.GoUInt64) : go.GoUInt64)) - (1i64 : go.GoUInt64) : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L454"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _i, _1 : (_p.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>), _2 : (null : go.Error) };
                _i = __tmp__._0;
                _remain = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _origP = _p;
        _p = (_p.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        var _m:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L460"
        while (((_p.length) > (0 : go.GoInt) : Bool)) {
            var _b = (_p[(0 : go.GoInt)] : go.GoUInt8);
            _p = (_p.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            _i = (_i + ((((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64) << _m : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L464"
            if ((_b & (128 : go.GoUInt8) : go.GoUInt8) == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L465"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : _i, _1 : _p, _2 : (null : go.Error) };
                    _i = __tmp__._0;
                    _remain = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _m = (_m + ((7i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L468"
            if ((_m >= (63i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L469"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _origP, _2 : go.Go.asInterface(_internal.golangdotorg.x.net.http2.hpack.Hpack__errvarintoverflow._errVarintOverflow, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decodingerrordotdecodingerror.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decodingerrordotDecodingError) };
                    _i = __tmp__._0;
                    _remain = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L472"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } = { _0 : (0i64 : go.GoUInt64), _1 : _origP, _2 : _internal.golangdotorg.x.net.http2.hpack.Hpack__errneedmore._errNeedMore };
            _i = __tmp__._0;
            _remain = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
