package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p224SqrtCandidate(_r:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L27"
        go._internal.crypto.internal.nistec.Nistec__p224ggonce._p224GGOnce.do_(function():Void {
            go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG = (go.Go.setRef(new go.GoArray<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>(96, 96, ...[for (i in 0 ... (96 > 96 ? 96 : 96 : go.GoInt).toBasic()) ({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element)]), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element }, 96) })) : go.Ref<go.GoArray<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L29"
            if (go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG != null) for (_i => _ in go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L30"
                if (_i == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L31"
                    go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG[(_i : go.GoInt)].setBytes((new go.Slice<go.GoUInt8>(28, 28, ...[
(106 : go.GoUInt8),
(15 : go.GoUInt8),
(236 : go.GoUInt8),
(103 : go.GoUInt8),
(133 : go.GoUInt8),
(152 : go.GoUInt8),
(167 : go.GoUInt8),
(146 : go.GoUInt8),
(12 : go.GoUInt8),
(85 : go.GoUInt8),
(178 : go.GoUInt8),
(212 : go.GoUInt8),
(11 : go.GoUInt8),
(45 : go.GoUInt8),
(111 : go.GoUInt8),
(251 : go.GoUInt8),
(190 : go.GoUInt8),
(163 : go.GoUInt8),
(216 : go.GoUInt8),
(206 : go.GoUInt8),
(243 : go.GoUInt8),
(251 : go.GoUInt8),
(54 : go.GoUInt8),
(50 : go.GoUInt8),
(220 : go.GoUInt8),
(105 : go.GoUInt8),
(27 : go.GoUInt8),
(116 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L36"
                    go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG[(_i : go.GoInt)].square((go.Go.setRef(go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG[(_i - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>));
                };
            };
        });
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        var _t1 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L68"
        _r.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L69"
        _r.mul(_x, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L70"
        _r.square(_r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L71"
        _r.mul(_x, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L72"
        _t0.square(_r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L73"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L74"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L76"
        _t0.mul(_r, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L77"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L78"
        _r.mul(_x, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L79"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (5 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L80"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L82"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L83"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L84"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (12 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L85"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L87"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L88"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L89"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (7 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L90"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L92"
        _r.mul(_r, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L93"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (17 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L94"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L96"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L97"
        _t1.square(_t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L98"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (48 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L99"
                _t1.square(_t1);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L101"
        _t0.mul(_t0, _t1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L102"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (31 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L103"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L105"
        _r.mul(_r, _t0);
        var _v = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).square(_r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L109"
        _v.mul(_v, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L112"
        _r.mul(_r, _x);
        var _p224MinusOne = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).sub((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>), (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).one());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L123"
        {
            var _i = (95 : go.GoInt);
            while ((_i >= (1 : go.GoInt) : Bool)) {
                var _w = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).set(_v);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L125"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (_i - (1 : go.GoInt) : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L126"
                        _w.square(_w);
                        _j++;
                    };
                };
var _cond = (_w.equal(_p224MinusOne) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L129"
                _v.select(_t0.mul(_v, (go.Go.setRef(go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG[((96 : go.GoInt) - _i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>)), _v, _cond);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224_sqrt.go#L130"
                _r.select(_t0.mul(_r, (go.Go.setRef(go._internal.crypto.internal.nistec.Nistec__p224gg._p224GG[(((96 : go.GoInt) - _i : go.GoInt) - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>)), _r, _cond);
                _i--;
            };
        };
    }
