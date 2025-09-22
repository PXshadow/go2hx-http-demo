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
function _ratTok(_ch:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ratconv.go#L18"
        return go._internal.strings.Strings_containsrune.containsRune(("+-/0123456789.eE" : go.GoString), _ch);
    }
