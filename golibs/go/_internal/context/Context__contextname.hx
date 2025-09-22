package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _contextName(_c:go._internal.context.Context_context.Context):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L518"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _c;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_stringerdott_stringer.__type__godot_internaldotcontextdotContext_t_stringerdotT_stringer) : go._internal.context.Context_t_stringer.T_stringer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.context.Context_t_stringer.T_stringer), _1 : false };
            }, _s = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L519"
                return (_s.string() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L521"
        return (go._internal.internal.reflectlite.Reflectlite_typeof.typeOf(({
            final __t__ = _c;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })).string() : go.GoString)?.__copy__();
    }
