package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.internal.edwards25519.Edwards25519.T_projP2_asInterface) class T_projP2_static_extension {
    @:keep
    @:tdfield
    static public function fromP3( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L203"
        (@:checkr _v ?? throw "null pointer dereference").x.set((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L204"
        (@:checkr _v ?? throw "null pointer dereference").y.set((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L205"
        (@:checkr _v ?? throw "null pointer dereference").z.set((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L206"
        return _v;
    }
    @:keep
    @:tdfield
    static public function fromP1xP1( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>, _p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L196"
        (@:checkr _v ?? throw "null pointer dereference").x.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L197"
        (@:checkr _v ?? throw "null pointer dereference").y.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").y, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L198"
        (@:checkr _v ?? throw "null pointer dereference").z.multiply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").z, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>), (go.Go.setRef((@:checkr _p ?? throw "null pointer dereference").t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement })) : go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L199"
        return _v;
    }
    @:keep
    @:tdfield
    static public function zero( _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> {
        @:recv var _v:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L59"
        (@:checkr _v ?? throw "null pointer dereference").x.zero();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L60"
        (@:checkr _v ?? throw "null pointer dereference").y.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L61"
        (@:checkr _v ?? throw "null pointer dereference").z.one();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L62"
        return _v;
    }
}
