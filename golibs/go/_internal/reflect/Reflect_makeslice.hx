package go._internal.reflect;
function makeSlice(_typ:go._internal.reflect.Reflect_type_.Type_, _len:go.GoInt, _cap:go.GoInt):go._internal.reflect.Reflect_value.Value {
        final value = go._internal.internal.reflect.Reflect.defaultValue(_typ);
        final slice = new go.Slice(_len, _cap.toBasic(), ...[for (i in 0 ... _len.toBasic()) value]);
        final t = @:privateAccess (cast _typ : go._internal.internal.reflect.Reflect._Type_asInterface).__type__;
        return new go._internal.reflect.Reflect_value.Value(new go.AnyInterface(slice, t));
    }
