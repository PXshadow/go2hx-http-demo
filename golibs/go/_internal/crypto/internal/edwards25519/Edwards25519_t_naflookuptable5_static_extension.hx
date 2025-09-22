package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.Edwards25519.T_nafLookupTable5_asInterface) class T_nafLookupTable5_static_extension {
    @:keep
    @:tdfield
    static public function selectInto( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5>, _dest:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>, _x:go.GoInt8):Void {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5> = _v;
        {
            var __tmp__ = (@:checkr _v ?? throw "null pointer dereference")._points[((_x / (2 : go.GoInt8) : go.GoInt8) : go.GoInt)];
            var x = (_dest : go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached);
            x.yplusX = __tmp__?.yplusX;
            x.yminusX = __tmp__?.yminusX;
            x.z = __tmp__?.z;
            x.t2d = __tmp__?.t2d;
        };
    }
    @:keep
    @:tdfield
    static public function fromP3( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):Void {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_naflookuptable5.T_nafLookupTable5> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L65"
        (@:checkr _v ?? throw "null pointer dereference")._points[(0 : go.GoInt)].fromP3(_q);
        var _q2 = (new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L67"
        _q2.add(_q, _q);
        var _tmpP3 = (new go._internal.crypto.internal.edwards25519.Edwards25519_point.Point() : go._internal.crypto.internal.edwards25519.Edwards25519_point.Point);
        var _tmpP1xP1 = (new go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1() : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L70"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (7 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/tables.go#L71"
                (@:checkr _v ?? throw "null pointer dereference")._points[(_i + (1 : go.GoInt) : go.GoInt)].fromP3(_tmpP3._fromP1xP1(_tmpP1xP1.add((go.Go.setRef(_q2, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_pointdotpoint.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_pointdotPoint })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>), (go.Go.setRef((@:checkr _v ?? throw "null pointer dereference")._points[(_i : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_projcacheddott_projcached.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_projcacheddotT_projCached })) : go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>))));
                _i++;
            };
        };
    }
}
