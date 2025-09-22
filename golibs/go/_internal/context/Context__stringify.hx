package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _stringify(_v:go.AnyInterface):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L732"
        {
            final __type__ = _v;
            if (go.Go.typeEquals(__type__, _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_stringerdott_stringer.__type__godot_internaldotcontextdotContext_t_stringerdotT_stringer)) {
                var _s:go._internal.context.Context_t_stringer.T_stringer = __type__ == null ? (null : go._internal.context.Context_t_stringer.T_stringer) : __type__.__underlying__() == null ? (null : go._internal.context.Context_t_stringer.T_stringer) : __type__ == null ? (null : go._internal.context.Context_t_stringer.T_stringer) : __type__.__underlying__().value;
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L734"
                return (_s.string() : go.GoString)?.__copy__();
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.basic(string_kind))) {
                var _s:go.GoString = __type__ == null ? "" : __type__.__underlying__() == null ? "" : go.Go.fromAsInterfaceToValue(__type__ == null ? "" : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L736"
                return _s?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L738"
        return ("<not Stringer>" : go.GoString);
    }
