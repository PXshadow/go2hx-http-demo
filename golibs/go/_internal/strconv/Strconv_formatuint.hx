package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function formatUint(_i:go.GoUInt64, _base:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L15"
        if (((true && (_i < (100i64 : go.GoUInt64) : Bool) : Bool) && (_base == (10 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L16"
            return go._internal.strconv.Strconv__small._small((_i : go.GoInt))?.__copy__();
        };
        var __tmp__ = go._internal.strconv.Strconv__formatbits._formatBits((null : go.Slice<go.GoUInt8>), _i, _base, false, false), __0:go.Slice<go.GoUInt8> = __tmp__._0, _s:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L19"
        return _s?.__copy__();
    }
