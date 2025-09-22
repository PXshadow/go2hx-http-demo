package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.crypto.internal.nistec.fiat.Fiat.P521Element_asInterface) class P521Element_static_extension {
    @:keep
    @:tdfield
    static public function invert( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        var _z = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).set(_e);
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L38"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L39"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L40"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L41"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L42"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L44"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L45"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L46"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L47"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L49"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L50"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L51"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (8 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L52"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L54"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L55"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L56"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (16 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L57"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L59"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L60"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L61"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (32 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L62"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L64"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L65"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L66"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L67"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (64 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L68"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L70"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L71"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L72"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L73"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (129 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L74"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L76"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L77"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L78"
        _t0.mul(_x, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L79"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (259 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L80"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L82"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L83"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L84"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L86"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521_invert.go#L88"
        return _e.set(_z);
    }
    @:keep
    @:tdfield
    static public function select( _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _a:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _b:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L125"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521selectznz._p521Selectznz(((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (_cond : go._internal.crypto.internal.nistec.fiat.Fiat_t_p521uint1.T_p521Uint1), ((go.Go.setRef((@:checkr _b ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), ((go.Go.setRef((@:checkr _a ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L127"
        return _v;
    }
    @:keep
    @:tdfield
    static public function square( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L119"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521square._p521Square((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L120"
        return _e;
    }
    @:keep
    @:tdfield
    static public function mul( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L113"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521mul._p521Mul((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L114"
        return _e;
    }
    @:keep
    @:tdfield
    static public function sub( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L107"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521sub._p521Sub((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L108"
        return _e;
    }
    @:keep
    @:tdfield
    static public function add( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t1:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L101"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521add._p521Add((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t1 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _t2 ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L102"
        return _e;
    }
    @:keep
    @:tdfield
    static public function setBytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _v:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L73"
        if ((_v.length) != ((66 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L74"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P521Element encoding" : go.GoString)) };
        };
        var _minusOneEncoding = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).sub((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>), (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).one()).bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L81"
        if (_v != null) for (_i => _ in _v) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L82"
            if ((_v[(_i : go.GoInt)] < _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L83"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L85"
            if ((_v[(_i : go.GoInt)] > _minusOneEncoding[(_i : go.GoInt)] : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L86"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("invalid P521Element encoding" : go.GoString)) };
            };
        };
        var _in:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(66, 66).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L91"
        (_in.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L92"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521invertendianness._p521InvertEndianness((_in.__slice__(0) : go.Slice<go.GoUInt8>));
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement(9, 9, ...[for (i in 0 ... 9) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L94"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521frombytes._p521FromBytes(((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521nonmontgomerydomainfieldelementdott_p521nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521nonmontgomerydomainfieldelementdotT_p521NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>), (go.Go.setRef(_in, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 66) })) : go.Ref<go.GoArray<go.GoUInt8>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L95"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521tomontgomery._p521ToMontgomery((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>), (go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521nonmontgomerydomainfieldelementdott_p521nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521nonmontgomerydomainfieldelementdotT_p521NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L96"
        return { _0 : _e, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _out:go.Ref<go.GoArray<go.GoUInt8>>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        var _tmp:go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement(9, 9, ...[for (i in 0 ... 9) (0 : go.GoUInt64)]);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L63"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521frommontgomery._p521FromMontgomery((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521nonmontgomerydomainfieldelementdott_p521nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521nonmontgomerydomainfieldelementdotT_p521NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>), (go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L64"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521tobytes._p521ToBytes(_out, ((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521nonmontgomerydomainfieldelementdott_p521nonmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521nonmontgomerydomainfieldelementdotT_p521NonMontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521nonmontgomerydomainfieldelement.T_p521NonMontgomeryDomainFieldElement>) : go.Ref<go.GoArray<go.GoUInt64>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L65"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521invertendianness._p521InvertEndianness((_out.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L66"
        return (_out.__slice__(0) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Slice<go.GoUInt8> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        var _out:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(66, 66).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L58"
        return _e._bytes((go.Go.setRef(_out, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 66) })) : go.Ref<go.GoArray<go.GoUInt8>>));
    }
    @:keep
    @:tdfield
    static public function set( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        (@:checkr _e ?? throw "null pointer dereference")._x = (@:checkr _t ?? throw "null pointer dereference")._x?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L50"
        return _e;
    }
    @:keep
    @:tdfield
    static public function isZero( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        var _zero = (new go.Slice<go.GoUInt8>((66 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        var _eBytes = _e.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L44"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _zero);
    }
    @:keep
    @:tdfield
    static public function equal( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _t:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.GoInt {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        var _eBytes = _e.bytes();
        var _tBytes = _t.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L37"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_eBytes, _tBytes);
    }
    @:keep
    @:tdfield
    static public function one( _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        @:recv var _e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L29"
        go._internal.crypto.internal.nistec.fiat.Fiat__p521setone._p521SetOne((go.Go.setRef((@:checkr _e ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p521montgomerydomainfieldelementdott_p521montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p521montgomerydomainfieldelementdotT_p521MontgomeryDomainFieldElement })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_t_p521montgomerydomainfieldelement.T_p521MontgomeryDomainFieldElement>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/fiat/p521.go#L30"
        return _e;
    }
}
