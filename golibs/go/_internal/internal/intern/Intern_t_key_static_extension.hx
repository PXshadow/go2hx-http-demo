package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.internal.intern.Intern.T_key_asInterface) class T_key_static_extension {
    @:keep
    @:tdfield
    static public function value( _k:go._internal.internal.intern.Intern_t_key.T_key):go.Ref<go._internal.internal.intern.Intern_value.Value> {
        @:recv var _k:go._internal.internal.intern.Intern_t_key.T_key = _k?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L55"
        if (_k._isString) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L56"
            return (go.Go.setRef(({ _cmpVal : new go.AnyInterface(_k._s, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))) } : go._internal.internal.intern.Intern_value.Value), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue })) : go.Ref<go._internal.internal.intern.Intern_value.Value>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L58"
        return (go.Go.setRef(({ _cmpVal : _k._cmpVal } : go._internal.internal.intern.Intern_value.Value), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue })) : go.Ref<go._internal.internal.intern.Intern_value.Value>);
    }
}
