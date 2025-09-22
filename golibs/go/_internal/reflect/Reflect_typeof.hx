package go._internal.reflect;
function typeOf(_i:go.AnyInterface):go._internal.reflect.Reflect_type_.Type_ {
        if (_i == null) return null;
        return new go._internal.internal.reflect.Reflect._Type_asInterface(go.Go.pointer(_i.type), _i.type);
    }
