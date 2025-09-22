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
function newInt(_x:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> {
        var _u = (_x : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L82"
        if ((_x < (0i64 : go.GoInt64) : Bool)) {
            _u = -_u;
        };
        var _abs:go.Slice<go._internal.math.big.Big_word.Word> = (null : go.Slice<go._internal.math.big.Big_word.Word>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L86"
        if (_x == ((0i64 : go.GoInt64))) {} else if ((true && ((_u >> (32i64 : go.GoUInt64) : go.GoUInt64) != (0i64 : go.GoUInt64)) : Bool)) {
            _abs = (new go.Slice<go._internal.math.big.Big_word.Word>(2, 2, ...[(_u : go._internal.math.big.Big_word.Word), ((_u >> (32i64 : go.GoUInt64) : go.GoUInt64) : go._internal.math.big.Big_word.Word)]).__setNumber32__() : go.Slice<go._internal.math.big.Big_word.Word>);
        } else {
            _abs = (new go.Slice<go._internal.math.big.Big_word.Word>(1, 1, ...[(_u : go._internal.math.big.Big_word.Word)]).__setNumber32__() : go.Slice<go._internal.math.big.Big_word.Word>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L92"
        return (go.Go.setRef(({ _neg : (_x < (0i64 : go.GoInt64) : Bool), _abs : _abs } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
    }
