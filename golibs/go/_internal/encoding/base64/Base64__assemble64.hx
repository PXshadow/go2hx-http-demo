package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
function _assemble64(_n1:go.GoUInt8, _n2:go.GoUInt8, _n3:go.GoUInt8, _n4:go.GoUInt8, _n5:go.GoUInt8, _n6:go.GoUInt8, _n7:go.GoUInt8, _n8:go.GoUInt8):{ var _0 : go.GoUInt64; var _1 : Bool; } {
        var _dn = (0 : go.GoUInt64), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L577"
        if ((((((((_n1 | _n2 : go.GoUInt8) | _n3 : go.GoUInt8) | _n4 : go.GoUInt8) | _n5 : go.GoUInt8) | _n6 : go.GoUInt8) | _n7 : go.GoUInt8) | _n8 : go.GoUInt8) == ((255 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L578"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : (0i64 : go.GoUInt64), _1 : false };
                _dn = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L580"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : Bool; } = { _0 : (((((((((_n1 : go.GoUInt64) << (58i64 : go.GoUInt64) : go.GoUInt64) | ((_n2 : go.GoUInt64) << (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n3 : go.GoUInt64) << (46i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n4 : go.GoUInt64) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n5 : go.GoUInt64) << (34i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n6 : go.GoUInt64) << (28i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n7 : go.GoUInt64) << (22i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_n8 : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64), _1 : true };
            _dn = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
