package go._internal.reflect;
function zero(_typ:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_value.Value {
        return new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(go._internal.internal.reflect.Reflect.defaultValue(_typ), _typ.__underlying__().value));
    }
