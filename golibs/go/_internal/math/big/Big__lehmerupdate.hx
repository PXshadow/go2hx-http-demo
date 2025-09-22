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
function _lehmerUpdate(a:go.Ref<go._internal.math.big.Big_int_.Int_>, b:go.Ref<go._internal.math.big.Big_int_.Int_>, _q:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go.Ref<go._internal.math.big.Big_int_.Int_>, _s:go.Ref<go._internal.math.big.Big_int_.Int_>, _t:go.Ref<go._internal.math.big.Big_int_.Int_>, _u0:go._internal.math.big.Big_word.Word, _u1:go._internal.math.big.Big_word.Word, _v0:go._internal.math.big.Big_word.Word, _v1:go._internal.math.big.Big_word.Word, _even:Bool):Void {
        (@:checkr _t ?? throw "null pointer dereference")._abs = (@:checkr _t ?? throw "null pointer dereference")._abs._setWord(_u0);
        (@:checkr _s ?? throw "null pointer dereference")._abs = (@:checkr _s ?? throw "null pointer dereference")._abs._setWord(_v0);
        (@:checkr _t ?? throw "null pointer dereference")._neg = !_even;
        (@:checkr _s ?? throw "null pointer dereference")._neg = _even;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L722"
        _t.mul(a, _t);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L723"
        _s.mul(b, _s);
        (@:checkr _r ?? throw "null pointer dereference")._abs = (@:checkr _r ?? throw "null pointer dereference")._abs._setWord(_u1);
        (@:checkr _q ?? throw "null pointer dereference")._abs = (@:checkr _q ?? throw "null pointer dereference")._abs._setWord(_v1);
        (@:checkr _r ?? throw "null pointer dereference")._neg = _even;
        (@:checkr _q ?? throw "null pointer dereference")._neg = !_even;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L730"
        _r.mul(a, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L731"
        _q.mul(b, _q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L733"
        a.add(_t, _s);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L734"
        b.add(_r, _q);
    }
