package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function getByString(_s:go.GoString):go.Ref<go._internal.internal.intern.Intern_value.Value> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L92"
        return go._internal.internal.intern.Intern__get._get(({ _s : _s?.__copy__(), _isString : true } : go._internal.internal.intern.Intern_t_key.T_key));
    }
