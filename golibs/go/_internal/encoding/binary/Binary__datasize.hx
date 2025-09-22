package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function _dataSize(_v:go._internal.reflect.Reflect_value.Value):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L477"
        {
            final __value__ = _v.kind();
            if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L479"
                {
                    var _s = (go._internal.encoding.binary.Binary__sizeof._sizeof(_v.type().elem()) : go.GoInt);
                    if ((_s >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L480"
                        return (_s * _v.len() : go.GoInt);
                    };
                };
            } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var _t = (_v.type() : go._internal.reflect.Reflect_type_.Type_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L485"
                {
                    var __tmp__ = go._internal.encoding.binary.Binary__structsize._structSize.load(({
                        final __t__ = _t;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })), _size:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L486"
                        return (go.Go.typeAssert(_size, go._internal.internal.reflect.GoType.basic(int_kind)) : go.GoInt);
                    };
                };
                var _size = (go._internal.encoding.binary.Binary__sizeof._sizeof(_t) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L489"
                go._internal.encoding.binary.Binary__structsize._structSize.store(({
                    final __t__ = _t;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), new go.AnyInterface(_size, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L490"
                return _size;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L493"
                if (_v.isValid()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L494"
                    return go._internal.encoding.binary.Binary__sizeof._sizeof(_v.type());
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L498"
        return (-1 : go.GoInt);
    }
