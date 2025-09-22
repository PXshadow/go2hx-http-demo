package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.internal.nistec.fiat.Fiat.P224Element_asInterface) class P224Element_static_extension {
    @:keep
    @:tdfield
    static public function invert( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        var _z = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).set(_e);
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L38"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L39"
        _t0.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L40"
        _z.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L41"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L42"
        _t1.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L43"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L44"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L46"
        _t1.mul(_z, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L47"
        _t2.square(_t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L48"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (6 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L49"
                _t2.square(_t2);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L51"
        _t1.mul(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L52"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L53"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L55"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L56"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L57"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L58"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L60"
        _z.mul(_z, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L61"
        _t1.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L62"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (14 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L63"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L65"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L66"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L67"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (17 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L68"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L70"
        _z.mul(_z, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L71"
        _t1.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L72"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (48 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L73"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L75"
        _z.mul(_z, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L76"
        _t1.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L77"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (31 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L78"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L80"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L81"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (97 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L82"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L84"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224_invert.go#L86"
        return _e.set(_z);
    }
    @:keep
    @:tdfield
    static public function select( _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _a:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _b:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L125"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224selectznz._p224Selectznz(((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (_cond : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224uint1.T_p224Uint1), ((go.Go.setRef((@:checkr _b ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), ((go.Go.setRef((@:checkr _a ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L127"
        return _v;
    }
    @:keep
    @:tdfield
    static public function square( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L119"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224square._p224Square((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L120"
        return _e;
    }
    @:keep
    @:tdfield
    static public function mul( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L113"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224mul._p224Mul((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L114"
        return _e;
    }
    @:keep
    @:tdfield
    static public function sub( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L107"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224sub._p224Sub((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L108"
        return _e;
    }
    @:keep
    @:tdfield
    static public function add( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L101"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224add._p224Add((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L102"
        return _e;
    }
    @:keep
    @:tdfield
    static public function setBytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _v:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L73"
        if ((_v.length) != ((28 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L74"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P224Element encoding" : go.GoString)) };
        };
        var _minusOneEncoding = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).sub((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>), (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).one()).bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L81"
        if (_v != null) for (_i => _ in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L82"
            if ((_v[(_i : go.GoInt)] < _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L83"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L85"
            if ((_v[(_i : go.GoInt)] > _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L86"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P224Element encoding" : go.GoString)) };
            };
        };
        var _in:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(28, 28).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L91"
        (_in.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L92"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224invertendianness._p224InvertEndianness((_in.__slice__(0) : go.Slice<go.GoUInt8>));
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L94"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224frombytes._p224FromBytes(((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224nonmontgomerydomainfieldelementdott_p224nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224nonmontgomerydomainfieldelementdotT_p224NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_in, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 28) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L95"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224tomontgomery._p224ToMontgomery((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>), (go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224nonmontgomerydomainfieldelementdott_p224nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224nonmontgomerydomainfieldelementdotT_p224NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L96"
        return { _0 : _e, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L63"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224frommontgomery._p224FromMontgomery((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224nonmontgomerydomainfieldelementdott_p224nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224nonmontgomerydomainfieldelementdotT_p224NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L64"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224tobytes._p224ToBytes(_out, ((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224nonmontgomerydomainfieldelementdott_p224nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224nonmontgomerydomainfieldelementdotT_p224NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224nonmontgomerydomainfieldelement.T_p224NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L65"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224invertendianness._p224InvertEndianness((_out.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L66"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(28, 28).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L58"
        return _e._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 28) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function set( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._x = (@:checkr _t ?? throw "null pointer dereference")._x?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L50"
        return _e;
    }
    @:keep
    @:tdfield
    static public function isZero( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        var _zero = (new go.Slice<go.GoUInt8>((28 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _eBytes = _e.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L44"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _zero);
    }
    @:keep
    @:tdfield
    static public function equal( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        var _eBytes = _e.bytes();
        var _tBytes = _t.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L37"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _tBytes);
    }
    @:keep
    @:tdfield
    static public function one( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L29"
        go._internal.crypto.internal.nistec.fiat.Fiat__p224setone._p224SetOne((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p224.go#L30"
        return _e;
    }
}
