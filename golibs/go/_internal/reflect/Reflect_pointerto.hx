package go._internal.reflect;
function pointerTo(_t:go._internal.reflect.Reflect_type_.Type_):go._internal.reflect.Reflect_type_.Type_ {
        final gt = @:privateAccess (_t : Dynamic)._common();
        var t = new go._internal.internal.reflect.Reflect._Type(pointerType({ get : () -> return gt }));
        return new go._internal.internal.reflect.Reflect._Type_asInterface(new go.Pointer(() -> return t,  value -> return t = value), t);
    }
