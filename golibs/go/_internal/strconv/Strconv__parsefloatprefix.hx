package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _parseFloatPrefix(_s:go.GoString, _bitSize:go.GoInt):{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L704"
        if (_bitSize == ((32 : go.GoInt))) {
            var __tmp__ = go._internal.strconv.Strconv__atof32._atof32(_s?.__copy__()), _f:go.GoFloat32 = __tmp__._0, _n:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L706"
            return { _0 : (_f : go.GoFloat64), _1 : _n, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L708"
        return go._internal.strconv.Strconv__atof64._atof64(_s?.__copy__());
    }
