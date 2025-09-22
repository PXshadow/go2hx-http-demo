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
function _maxPow(_b:go._internal.math.big.Big_word.Word):{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go.GoInt; } {
        var _p = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _n = (0 : go.GoInt);
        {
            final __tmp__0 = _b;
            final __tmp__1 = (1 : go.GoInt);
            _p = @:binopAssign __tmp__0;
            _n = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L33"
        {
            var _max = ((-1u32 : go._internal.math.big.Big_word.Word) / _b : go._internal.math.big.Big_word.Word);
            while ((_p <= _max : Bool)) {
                _p = (_p * (_b) : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L36"
                _n++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L39"
        return { _0 : _p, _1 : _n };
    }
