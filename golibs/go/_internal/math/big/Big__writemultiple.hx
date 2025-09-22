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
function _writeMultiple(_s:go._internal.fmt.Fmt_state.State, _text:go.GoString, _count:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L45"
        if (((_text.length) > (0 : go.GoInt) : Bool)) {
            var _b = (_text : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L47"
            while ((_count > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L48"
                _s.write(_b);
                _count--;
            };
        };
    }
