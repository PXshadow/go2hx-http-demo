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
function _euclidUpdate(a:go.Ref<go._internal.math.big.Big_int_.Int_>, b:go.Ref<go._internal.math.big.Big_int_.Int_>, ua:go.Ref<go._internal.math.big.Big_int_.Int_>, ub:go.Ref<go._internal.math.big.Big_int_.Int_>, _q:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go.Ref<go._internal.math.big.Big_int_.Int_>, _t:go.Ref<go._internal.math.big.Big_int_.Int_>, _extended:Bool):Void {
        {
            var __tmp__ = _q.quoRem(a, b, _r);
            _q = @:tmpset0 __tmp__._0;
            _r = @:tmpset0 __tmp__._1;
        };
        {
            var __tmp__ = (b : go._internal.math.big.Big_int_.Int_)?.__copy__();
            var x = (a : go._internal.math.big.Big_int_.Int_);
            x._neg = __tmp__?._neg;
            x._abs = __tmp__?._abs;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L744"
        if (_extended) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L746"
            _t.set(ub);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L747"
            _s.mul(ub, _q);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L748"
            ub.sub(ua, _s);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L749"
            ua.set(_t);
        };
    }
