package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function withDeadlineCause(_parent:go._internal.context.Context_context.Context, _d:go._internal.time.Time_time.Time, _cause:go.Error):{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelfunc.CancelFunc; } {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L614"
            if (_parent == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L615"
                throw new go.AnyInterface(("cannot create context from nil parent" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L617"
            {
                var __tmp__ = _parent.deadline(), _cur:go._internal.time.Time_time.Time = __tmp__._0, _ok:Bool = __tmp__._1;
                if ((_ok && _cur.before(_d?.__copy__()) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L619"
                    return go._internal.context.Context_withcancel.withCancel(_parent);
                };
            };
            var _c = (go.Go.setRef(({ _deadline : _d?.__copy__() } : go._internal.context.Context_t_timerctx.T_timerCtx), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx })) : go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L624"
            (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._propagateCancel(_parent, go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx })));
            var _dur = (go._internal.time.Time_until.until(_d?.__copy__()) : go._internal.time.Time_duration.Duration);
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L626"
            if ((_dur <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L627"
                _c._cancel(true, go._internal.context.Context_deadlineexceeded.deadlineExceeded, _cause);
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L628"
                return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx })), _1 : function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L628"
                    _c._cancel(false, go._internal.context.Context_canceled.canceled, (null : go.Error));
                } };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L630"
            (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._mu.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L632"
            if ((@:checkr _c ?? throw "null pointer dereference")._cancelCtx._err == null) {
                (@:checkr _c ?? throw "null pointer dereference")._timer = go._internal.time.Time_afterfunc.afterFunc(_dur, function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L634"
                    _c._cancel(true, go._internal.context.Context_deadlineexceeded.deadlineExceeded, _cause);
                });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L637"
            {
                final __ret__:{ var _0 : go._internal.context.Context_context.Context; var _1 : go._internal.context.Context_cancelfunc.CancelFunc; } = { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx })), _1 : function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L637"
                    _c._cancel(true, go._internal.context.Context_canceled.canceled, (null : go.Error));
                } };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (null : go._internal.context.Context_context.Context), _1 : (null : go._internal.context.Context_cancelfunc.CancelFunc) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (null : go._internal.context.Context_context.Context), _1 : (null : go._internal.context.Context_cancelfunc.CancelFunc) };
            };
        };
    }
