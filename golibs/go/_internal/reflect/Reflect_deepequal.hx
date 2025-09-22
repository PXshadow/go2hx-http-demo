package go._internal.reflect;
function deepEqual(_x:go.AnyInterface, _y:go.AnyInterface):Bool {
        if (new go._internal.reflect.Reflect_value.Value(_x).isNil() || new go._internal.reflect.Reflect_value.Value(_y).isNil()) {
            return (_x : go.AnyInterface) == (_y : go.AnyInterface);
        };
        var v1 = go._internal.reflect.Reflect_valueof.valueOf(_x);
        var v2 = go._internal.reflect.Reflect_valueof.valueOf(_y);
        return go._internal.internal.reflect.Reflect.deepValueEqual(v1, v2, null, 0);
    }
