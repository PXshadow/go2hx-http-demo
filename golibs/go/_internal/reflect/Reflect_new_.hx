package go._internal.reflect;
function new_(_typ:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_value.Value {
        var value = go._internal.internal.reflect.Reflect.defaultValue(_typ);
        var ptr = new Pointer(() -> return value,  x -> return value = x);
        return new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(ptr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> return @:privateAccess (_typ : Dynamic)._common() }))));
    }
