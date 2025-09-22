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
@:keep @:allow(go._internal.math.big.Big.T_decimal_asInterface) class T_decimal_static_extension {
    @:keep
    @:tdfield
    static public function _roundDown( _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _n:go.GoInt):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L252"
        if (((_n < (0 : go.GoInt) : Bool) || (_n >= ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L253"
            return;
        };
        (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, _n) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L256"
        go._internal.math.big.Big__trim._trim(_x);
    }
    @:keep
    @:tdfield
    static public function _roundUp( _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _n:go.GoInt):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L227"
        if (((_n < (0 : go.GoInt) : Bool) || (_n >= ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L228"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L233"
        while (((_n > (0 : go.GoInt) : Bool) && ((@:checkr _x ?? throw "null pointer dereference")._mant[(_n - (1 : go.GoInt) : go.GoInt)] >= (57 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L234"
            _n--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L237"
        if (_n == ((0 : go.GoInt))) {
            (@:checkr _x ?? throw "null pointer dereference")._mant[(0 : go.GoInt)] = (49 : go.GoUInt8);
            (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L241"
            (@:checkr _x ?? throw "null pointer dereference")._exp++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L242"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L246"
        (@:checkr _x ?? throw "null pointer dereference")._mant[(_n - (1 : go.GoInt) : go.GoInt)]++;
        (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, _n) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _round( _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _n:go.GoInt):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L215"
        if (((_n < (0 : go.GoInt) : Bool) || (_n >= ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L216"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L219"
        if (go._internal.math.big.Big__shouldroundup._shouldRoundUp(_x, _n)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L220"
            _x._roundUp(_n);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L222"
            _x._roundDown(_n);
        };
    }
    @:keep
    @:tdfield
    static public function string( _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>):go.GoString {
        @:recv var _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L161"
        if (((@:checkr _x ?? throw "null pointer dereference")._mant.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L162"
            return ("0" : go.GoString);
        };
        var _buf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L166"
        if (((@:checkr _x ?? throw "null pointer dereference")._exp <= (0 : go.GoInt) : Bool)) {
            _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((2 : go.GoInt) + (-(@:checkr _x ?? throw "null pointer dereference")._exp) : go.GoInt) + ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...((("0." : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _buf = go._internal.math.big.Big__appendzeros._appendZeros(_buf, -(@:checkr _x ?? throw "null pointer dereference")._exp);
            _buf = (_buf.__append__(...((@:checkr _x ?? throw "null pointer dereference")._mant : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        } else if (((@:checkr _x ?? throw "null pointer dereference")._exp < ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool)) {
            _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), ((1 : go.GoInt) + ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...(((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._exp) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__((46 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...(((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__((@:checkr _x ?? throw "null pointer dereference")._exp) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        } else {
            _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (@:checkr _x ?? throw "null pointer dereference")._exp).__setNumber32__() : go.Slice<go.GoUInt8>);
            _buf = (_buf.__append__(...((@:checkr _x ?? throw "null pointer dereference")._mant : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            _buf = go._internal.math.big.Big__appendzeros._appendZeros(_buf, ((@:checkr _x ?? throw "null pointer dereference")._exp - ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L188"
        return (_buf : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _init( _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _m:go._internal.math.big.Big_t_nat.T_nat, _shift:go.GoInt):Void {
        @:recv var _x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L57"
        if ((_m.length) == ((0 : go.GoInt))) {
            (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
            (@:checkr _x ?? throw "null pointer dereference")._exp = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L60"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L66"
        if ((_shift < (0 : go.GoInt) : Bool)) {
            var _ntz = (_m._trailingZeroBits() : go.GoUInt);
            var _s = (-_shift : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L69"
            if ((_s >= _ntz : Bool)) {
                _s = _ntz;
            };
            _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shr(_m, _s);
            _shift = (_shift + ((_s : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L77"
        if ((_shift > (0 : go.GoInt) : Bool)) {
            _m = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl(_m, (_shift : go.GoUInt));
            _shift = (0 : go.GoInt);
        };
        var _s = _m._utoa((10 : go.GoInt));
        var _n = (_s.length : go.GoInt);
        (@:checkr _x ?? throw "null pointer dereference")._exp = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L88"
        while (((_n > (0 : go.GoInt) : Bool) && (_s[(_n - (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L89"
            _n--;
        };
        (@:checkr _x ?? throw "null pointer dereference")._mant = (((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...((_s.__slice__(0, _n) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L94"
        if ((_shift < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L95"
            while ((_shift < (-28 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L96"
                go._internal.math.big.Big__shr._shr(_x, (28u32 : go.GoUInt));
                _shift = (_shift + ((28 : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L99"
            go._internal.math.big.Big__shr._shr(_x, (-_shift : go.GoUInt));
        };
    }
    @:keep
    @:tdfield
    static public function _at( _d:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _i:go.GoInt):go.GoUInt8 {
        @:recv var _d:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L34"
        if ((((0 : go.GoInt) <= _i : Bool) && (_i < ((@:checkr _d ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L35"
            return (@:checkr _d ?? throw "null pointer dereference")._mant[(_i : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L37"
        return (48 : go.GoUInt8);
    }
}
