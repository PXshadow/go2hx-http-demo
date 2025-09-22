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
function _roundShortest(_d:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _x:go.Ref<go._internal.math.big.Big_float_.Float_>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L171"
        if (((@:checkr _d ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L172"
            return;
        };
        var _mant = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._set((@:checkr _x ?? throw "null pointer dereference")._mant) : go._internal.math.big.Big_t_nat.T_nat);
        var _exp = (((@:checkr _x ?? throw "null pointer dereference")._exp : go.GoInt) - _mant._bitLen() : go.GoInt);
        var _s = (_mant._bitLen() - (((@:checkr _x ?? throw "null pointer dereference")._prec + (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L189"
        if ((_s < (0 : go.GoInt) : Bool)) {
            _mant = _mant._shl(_mant, (-_s : go.GoUInt));
        } else if ((_s > (0 : go.GoInt) : Bool)) {
            _mant = _mant._shr(_mant, (_s : go.GoUInt));
        };
        _exp = (_exp + (_s) : go.GoInt);
        var _lower:go._internal.math.big.Big_t_decimal.T_decimal = ({} : go._internal.math.big.Big_t_decimal.T_decimal);
        var _tmp:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L201"
        _lower._init(_tmp._sub(_mant, go._internal.math.big.Big__natone._natOne), _exp);
        var _upper:go._internal.math.big.Big_t_decimal.T_decimal = ({} : go._internal.math.big.Big_t_decimal.T_decimal);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L205"
        _upper._init(_tmp._add(_mant, go._internal.math.big.Big__natone._natOne), _exp);
        var _inclusive = ((_mant[(0 : go.GoInt)] & (2u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L214"
        if ((@:checkr _d ?? throw "null pointer dereference")._mant != null) for (_i => _m in (@:checkr _d ?? throw "null pointer dereference")._mant) {
            var _l = (_lower._at(_i) : go.GoUInt8);
            var _u = (_upper._at(_i) : go.GoUInt8);
            var _okdown = ((_l != _m) || (_inclusive && (_i + (1 : go.GoInt) : go.GoInt) == ((_lower._mant.length)) : Bool) : Bool);
            var _okup = ((_m != _u) && (((_inclusive || ((_m + (1 : go.GoUInt8) : go.GoUInt8) < _u : Bool) : Bool) || ((_i + (1 : go.GoInt) : go.GoInt) < (_upper._mant.length) : Bool) : Bool)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L229"
            if ((_okdown && _okup : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L231"
                _d._round((_i + (1 : go.GoInt) : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L232"
                return;
            } else if (_okdown) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L234"
                _d._roundDown((_i + (1 : go.GoInt) : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L235"
                return;
            } else if (_okup) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L237"
                _d._roundUp((_i + (1 : go.GoInt) : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/ftoa.go#L238"
                return;
            };
        };
    }
