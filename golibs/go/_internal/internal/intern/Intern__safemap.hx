package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function _safeMap():go.GoMap<go._internal.internal.intern.Intern_t_key.T_key, go.Ref<go._internal.internal.intern.Intern_value.Value>> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L74"
        if (go._internal.internal.intern.Intern__intern._intern.value() == (("leaky" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L75"
            return ({
                final x = new go.GoMap.GoObjectMap<go._internal.internal.intern.Intern_t_key.T_key, go.Ref<go._internal.internal.intern.Intern_value.Value>>();
                x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_t_keydott_key.__type__godot_internaldotinternaldotinterndotIntern_t_keydotT_key);
                x.__defaultValue__ = () -> (null : go.Ref<go._internal.internal.intern.Intern_value.Value>);
                {};
                cast x;
            } : go.GoMap<go._internal.internal.intern.Intern_t_key.T_key, go.Ref<go._internal.internal.intern.Intern_value.Value>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L77"
        return (({
            final x:go.GoMap.GoObjectMap<go._internal.internal.intern.Intern_t_key.T_key, go.Ref<go._internal.internal.intern.Intern_value.Value>> = null;
            cast x;
        } : go.GoMap<go._internal.internal.intern.Intern_t_key.T_key, go.Ref<go._internal.internal.intern.Intern_value.Value>>));
    }
