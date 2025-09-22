package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _parseSignedOffset(_value:go.GoString):go.GoInt {
        var _sign = (_value[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1475"
        if (((_sign != (45 : go.GoUInt8)) && (_sign != (43 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1476"
            return (0 : go.GoInt);
        };
        var __tmp__ = (go._internal.time.Time__leadingint._leadingInt((_value.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__()) : { var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; }), _x:go.GoUInt64 = __tmp__._0, _rem:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1481"
        if (((_err != null) || ((_value.__slice__((1 : go.GoInt)) : go.GoString) == _rem) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1482"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1484"
        if ((_x > (23i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1485"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1487"
        return ((_value.length) - (_rem.length) : go.GoInt);
    }
