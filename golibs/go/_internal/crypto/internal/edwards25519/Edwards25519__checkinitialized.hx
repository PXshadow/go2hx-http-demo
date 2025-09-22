package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _checkInitialized(_points:haxe.Rest<go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>>):Void {
        var _points = new go.Slice<go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>>(_points.length, 0, ..._points);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L41"
        if (_points != null) for (__9 => _p in _points) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L42"
            if (((new go.AnyInterface((@:checkr _p ?? throw "null pointer dereference")._x, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement)) == new go.AnyInterface(((new go._internal.crypto.internal.edwards25519.field.Field_element.Element() : go._internal.crypto.internal.edwards25519.field.Field_element.Element)), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement))) && (new go.AnyInterface((@:checkr _p ?? throw "null pointer dereference")._y, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement)) == new go.AnyInterface(((new go._internal.crypto.internal.edwards25519.field.Field_element.Element() : go._internal.crypto.internal.edwards25519.field.Field_element.Element)), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotfield_elementdotelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotfielddotField_elementdotElement))) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L43"
                throw new go.AnyInterface(("edwards25519: use of uninitialized Point" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
