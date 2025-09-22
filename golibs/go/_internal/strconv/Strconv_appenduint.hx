package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function appendUint(_dst:go.Slice<go.GoUInt8>, _i:go.GoUInt64, _base:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L51"
        if (((true && (_i < (100i64 : go.GoUInt64) : Bool) : Bool) && (_base == (10 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L52"
            return (_dst.__append__(...(go._internal.strconv.Strconv__small._small((_i : go.GoInt)) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = go._internal.strconv.Strconv__formatbits._formatBits(_dst, _i, _base, false, true);
            _dst = @:tmpset0 __tmp__._0;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L55"
        return _dst;
    }
