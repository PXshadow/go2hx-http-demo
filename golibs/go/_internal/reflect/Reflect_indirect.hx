package go._internal.reflect;
function indirect(_v:go._internal.reflect.Reflect_value.Value):go._internal.reflect.Reflect_value.Value {
        if (_v.kind() != go._internal.reflect.Reflect_pointer.pointer) {
            return _v;
        } else {
            return _v.elem();
        };
    }
