package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
function _assemble32(_n1:go.GoUInt8, _n2:go.GoUInt8, _n3:go.GoUInt8, _n4:go.GoUInt8):{ var _0 : go.GoUInt32; var _1 : Bool; } {
        var _dn = (0 : go.GoUInt32), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L561"
        if ((((_n1 | _n2 : go.GoUInt8) | _n3 : go.GoUInt8) | _n4 : go.GoUInt8) == ((255 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L562"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : (0u32 : go.GoUInt32), _1 : false };
                _dn = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L564"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : (((((_n1 : go.GoUInt32) << (26i64 : go.GoUInt64) : go.GoUInt32) | ((_n2 : go.GoUInt32) << (20i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_n3 : go.GoUInt32) << (14i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_n4 : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32), _1 : true };
            _dn = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
