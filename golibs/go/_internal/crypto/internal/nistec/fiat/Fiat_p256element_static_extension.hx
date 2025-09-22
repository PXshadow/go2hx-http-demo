package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.internal.nistec.fiat.Fiat.P256Element_asInterface) class P256Element_static_extension {
    @:keep
    @:tdfield
    static public function invert( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        var _z = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).set(_e);
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L37"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L38"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L39"
        _z.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L40"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L41"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L42"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L43"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L45"
        _t0.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L46"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L47"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (6 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L48"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L50"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L51"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L52"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L54"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L55"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L56"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L57"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L58"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (16 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L59"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L61"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L62"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (15 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L63"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L65"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L66"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (17 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L67"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L69"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L70"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (143 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L71"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L73"
        _t0.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L74"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (47 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L75"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L77"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L78"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L79"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L81"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256_invert.go#L83"
        return _e.set(_z);
    }
    @:keep
    @:tdfield
    static public function select( _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _a:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _b:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L125"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256selectznz._p256Selectznz(((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (_cond : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256uint1.T_p256Uint1), ((go.Go.setRef((@:checkr _b ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), ((go.Go.setRef((@:checkr _a ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L127"
        return _v;
    }
    @:keep
    @:tdfield
    static public function square( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L119"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256square._p256Square((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L120"
        return _e;
    }
    @:keep
    @:tdfield
    static public function mul( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L113"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256mul._p256Mul((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L114"
        return _e;
    }
    @:keep
    @:tdfield
    static public function sub( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L107"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256sub._p256Sub((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L108"
        return _e;
    }
    @:keep
    @:tdfield
    static public function add( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L101"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256add._p256Add((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L102"
        return _e;
    }
    @:keep
    @:tdfield
    static public function setBytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _v:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L73"
        if ((_v.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L74"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P256Element encoding" : go.GoString)) };
        };
        var _minusOneEncoding = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).sub((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>), (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).one()).bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L81"
        if (_v != null) for (_i => _ in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L82"
            if ((_v[(_i : go.GoInt)] < _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L83"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L85"
            if ((_v[(_i : go.GoInt)] > _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L86"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P256Element encoding" : go.GoString)) };
            };
        };
        var _in:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L91"
        (_in.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L92"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256invertendianness._p256InvertEndianness((_in.__slice__(0) : go.Slice<go.GoUInt8>));
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L94"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256frombytes._p256FromBytes(((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256nonmontgomerydomainfieldelementdott_p256nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256nonmontgomerydomainfieldelementdotT_p256NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_in, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L95"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256tomontgomery._p256ToMontgomery((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>), (go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256nonmontgomerydomainfieldelementdott_p256nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256nonmontgomerydomainfieldelementdotT_p256NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L96"
        return { _0 : _e, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L63"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256frommontgomery._p256FromMontgomery((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256nonmontgomerydomainfieldelementdott_p256nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256nonmontgomerydomainfieldelementdotT_p256NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L64"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256tobytes._p256ToBytes(_out, ((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256nonmontgomerydomainfieldelementdott_p256nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256nonmontgomerydomainfieldelementdotT_p256NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256nonmontgomerydomainfieldelement.T_p256NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L65"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256invertendianness._p256InvertEndianness((_out.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L66"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L58"
        return _e._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 32) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function set( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._x = (@:checkr _t ?? throw "null pointer dereference")._x?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L50"
        return _e;
    }
    @:keep
    @:tdfield
    static public function isZero( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        var _zero = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _eBytes = _e.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L44"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _zero);
    }
    @:keep
    @:tdfield
    static public function equal( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        var _eBytes = _e.bytes();
        var _tBytes = _t.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L37"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _tBytes);
    }
    @:keep
    @:tdfield
    static public function one( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L29"
        go._internal.crypto.internal.nistec.fiat.Fiat__p256setone._p256SetOne((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p256.go#L30"
        return _e;
    }
}
