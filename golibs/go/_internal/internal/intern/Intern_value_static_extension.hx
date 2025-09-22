package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.internal.intern.Intern.Value_asInterface) class Value_static_extension {
    @:keep
    @:tdfield
    static public function get( _v:go.Ref<go._internal.internal.intern.Intern_value.Value>):go.AnyInterface {
        @:recv var _v:go.Ref<go._internal.internal.intern.Intern_value.Value> = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L32"
        return (@:checkr _v ?? throw "null pointer dereference")._cmpVal;
    }
}
