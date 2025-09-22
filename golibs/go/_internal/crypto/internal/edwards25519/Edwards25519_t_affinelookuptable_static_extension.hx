package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.Edwards25519.T_affineLookupTable_asInterface) class T_affineLookupTable_static_extension {
    @:keep
    @:tdfield
    static public function selectInto( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>, _dest:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>, _x:go.GoInt8):Void {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable> = _v;
        var _xmask = (_x >> (7i64 : go.GoUInt64) : go.GoInt8);
        var _xabs = ((((_x + _xmask : go.GoInt8)) ^ _xmask : go.GoInt8) : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L111"
        _dest.zero();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L112"
        {
            var _j = (1 : go.GoInt);
            while ((_j <= (8 : go.GoInt) : Bool)) {
                var _cond = (go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_xabs, (_j : go.GoUInt8)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L115"
                _dest.select((go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._points[(_j - (1 : go.GoInt) : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinecacheddott_affinecached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinecacheddotT_affineCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>), _dest, _cond);
                _j++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L118"
        _dest.condNeg(((_xmask & (1 : go.GoInt8) : go.GoInt8) : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function fromP3( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):Void {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinelookuptable.T_affineLookupTable> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L52"
        (@:checkr _v ?? throw "null pointer dereference")._points[(0 : go.GoInt)].fromP3(_q);
        var _tmpP3 = (new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point);
        var _tmpP1xP1 = (new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L55"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (7 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L57"
                (@:checkr _v ?? throw "null pointer dereference")._points[(_i + (1 : go.GoInt) : go.GoInt)].fromP3(_tmpP3._fromP1xP1(_tmpP1xP1.addAffine(_q, (go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._points[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_affinecacheddott_affinecached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_affinecacheddotT_affineCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>))));
                _i++;
            };
        };
    }
}
