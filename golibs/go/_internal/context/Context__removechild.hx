package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function _removeChild(_parent:go._internal.context.Context_context.Context, _child:go._internal.context.Context_t_canceler.T_canceler):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L385"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _parent;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_stopctxdott_stopctx.__type__godot_internaldotcontextdotContext_t_stopctxdotT_stopCtx) : go._internal.context.Context_t_stopctx.T_stopCtx), _1 : true };
            } catch(__exception__) {
                { _0 : ({} : go._internal.context.Context_t_stopctx.T_stopCtx), _1 : false };
            }, _s = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L386"
                _s._stop();
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L387"
                return;
            };
        };
        var __tmp__ = go._internal.context.Context__parentcancelctx._parentCancelCtx(_parent), _p:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L390"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L391"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L393"
        (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L394"
        if ((@:checkr _p ?? throw "null pointer dereference")._children != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L395"
            if ((@:checkr _p ?? throw "null pointer dereference")._children != null) (@:checkr _p ?? throw "null pointer dereference")._children.__remove__(_child);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L397"
        (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
    }
