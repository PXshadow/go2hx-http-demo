package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _trim(_x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>):Void {
        var _i = ((@:checkr _x ?? throw "null pointer dereference")._mant.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L263"
        while (((_i > (0 : go.GoInt) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._mant[(_i - (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L264"
            _i--;
        };
        (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, _i) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L267"
        if (_i == ((0 : go.GoInt))) {
            (@:checkr _x ?? throw "null pointer dereference")._exp = (0 : go.GoInt);
        };
    }
