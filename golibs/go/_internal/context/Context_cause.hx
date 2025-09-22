package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
function cause(_c:go._internal.context.Context_context.Context):go.Error {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L284"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_c.value(new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) })))), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })) : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>), _1 : false };
                }, _cc = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L285"
                    (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                    {
                        final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L287"
                    {
                        final __ret__:go.Error = (@:checkr _cc ?? throw "null pointer dereference")._cause;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L289"
            {
                final __ret__:go.Error = (null : go.Error);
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
