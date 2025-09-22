package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function get(_cmpVal:go.AnyInterface):go.Ref<go._internal.internal.intern.Intern_value.Value> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L85"
        return go._internal.internal.intern.Intern__get._get(go._internal.internal.intern.Intern__keyfor._keyFor(_cmpVal)?.__copy__());
    }
