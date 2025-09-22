package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.internal.nistec.fiat.Fiat.P384Element_asInterface) class P384Element_static_extension {
    @:keep
    @:tdfield
    static public function invert( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        var _z = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).set(_e);
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>);
        var _t2 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>);
        var _t3 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L42"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L43"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L44"
        _z.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L45"
        _t1.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L46"
        _z.square(_t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L47"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L48"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L50"
        _z.mul(_t1, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L51"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L52"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (6 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L53"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L55"
        _t0.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L56"
        _t2.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L57"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (12 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L58"
                _t2.square(_t2);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L60"
        _t0.mul(_t0, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L61"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (6 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L62"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L64"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L65"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L66"
        _t2.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L67"
        _t0.square(_t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L68"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L69"
        _t3.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L70"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (31 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L71"
                _t3.square(_t3);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L73"
        _t2.mul(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L74"
        _t3.square(_t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L75"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (63 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L76"
                _t3.square(_t3);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L78"
        _t2.mul(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L79"
        _t3.square(_t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L80"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (126 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L81"
                _t3.square(_t3);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L83"
        _t2.mul(_t2, _t3);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L84"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L85"
                _t2.square(_t2);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L87"
        _t1.mul(_t1, _t2);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L88"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (33 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L89"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L91"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L92"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (94 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L93"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L95"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L96"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L97"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L99"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384_invert.go#L101"
        return _e.set(_z);
    }
    @:keep
    @:tdfield
    static public function select( _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _a:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _b:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L125"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384selectznz._p384Selectznz(((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (_cond : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384uint1.T_p384Uint1), ((go.Go.setRef((@:checkr _b ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), ((go.Go.setRef((@:checkr _a ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L127"
        return _v;
    }
    @:keep
    @:tdfield
    static public function square( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L119"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384square._p384Square((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L120"
        return _e;
    }
    @:keep
    @:tdfield
    static public function mul( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L113"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384mul._p384Mul((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L114"
        return _e;
    }
    @:keep
    @:tdfield
    static public function sub( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L107"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384sub._p384Sub((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L108"
        return _e;
    }
    @:keep
    @:tdfield
    static public function add( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L101"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384add._p384Add((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L102"
        return _e;
    }
    @:keep
    @:tdfield
    static public function setBytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _v:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L73"
        if ((_v.length) != ((48 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L74"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P384Element encoding" : go.GoString)) };
        };
        var _minusOneEncoding = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).sub((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>), (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).one()).bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L81"
        if (_v != null) for (_i => _ in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L82"
            if ((_v[(_i : go.GoInt)] < _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L83"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L85"
            if ((_v[(_i : go.GoInt)] > _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L86"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P384Element encoding" : go.GoString)) };
            };
        };
        var _in:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(48, 48).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L91"
        (_in.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L92"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384invertendianness._p384InvertEndianness((_in.__slice__(0) : go.Slice<go.GoUInt8>));
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement(6, 6, ...[for (i in 0 ... 6) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L94"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384frombytes._p384FromBytes(((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384nonmontgomerydomainfieldelementdott_p384nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384nonmontgomerydomainfieldelementdotT_p384NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_in, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 48) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L95"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384tomontgomery._p384ToMontgomery((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>), (go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384nonmontgomerydomainfieldelementdott_p384nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384nonmontgomerydomainfieldelementdotT_p384NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L96"
        return { _0 : _e, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement(6, 6, ...[for (i in 0 ... 6) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L63"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384frommontgomery._p384FromMontgomery((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384nonmontgomerydomainfieldelementdott_p384nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384nonmontgomerydomainfieldelementdotT_p384NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L64"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384tobytes._p384ToBytes(_out, ((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384nonmontgomerydomainfieldelementdott_p384nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384nonmontgomerydomainfieldelementdotT_p384NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelement.T_p384NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L65"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384invertendianness._p384InvertEndianness((_out.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L66"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(48, 48).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L58"
        return _e._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 48) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function set( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._x = (@:checkr _t ?? throw "null pointer dereference")._x?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L50"
        return _e;
    }
    @:keep
    @:tdfield
    static public function isZero( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        var _zero = (new go.Slice<go.GoUInt8>((48 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _eBytes = _e.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L44"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _zero);
    }
    @:keep
    @:tdfield
    static public function equal( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        var _eBytes = _e.bytes();
        var _tBytes = _t.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L37"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _tBytes);
    }
    @:keep
    @:tdfield
    static public function one( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L29"
        go._internal.crypto.internal.nistec.fiat.Fiat__p384setone._p384SetOne((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p384montgomerydomainfieldelementdott_p384montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p384montgomerydomainfieldelementdotT_p384MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p384montgomerydomainfieldelement.T_p384MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p384.go#L30"
        return _e;
    }
}
