package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_cancelCtx_asInterface) class T_cancelCtx_static_extension {
    @:keep
    @:tdfield
    static public function _cancel( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>, _removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L532"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L533"
            throw new go.AnyInterface(("context: internal error: missing cancel error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L535"
        if (_cause == null) {
            _cause = _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L538"
        (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L539"
        if ((@:checkr _c ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L540"
            (@:checkr _c ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L541"
            return;
        };
        (@:checkr _c ?? throw "null pointer dereference")._err = _err;
        (@:checkr _c ?? throw "null pointer dereference")._cause = _cause;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert((@:checkr _c ?? throw "null pointer dereference")._done.load(), go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) })) : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>), _1 : false };
        }, _d = __tmp__._0, __0 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L546"
        if (_d == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L547"
            (@:checkr _c ?? throw "null pointer dereference")._done.store(new go.AnyInterface(go._internal.context.Context__closedchan._closedchan, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }))));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L549"
            if (_d != null) _d.__close__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L551"
        if ((@:checkr _c ?? throw "null pointer dereference")._children != null) for (_child => _ in (@:checkr _c ?? throw "null pointer dereference")._children) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L553"
            _child._cancel(false, _err, _cause);
        };
        (@:checkr _c ?? throw "null pointer dereference")._children = (null : go.GoMap<go._internal.context.Context_t_canceler.T_canceler, go._internal.context.Context_t__struct_23.T__struct_23>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L556"
        (@:checkr _c ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L558"
        if (_removeFromParent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L559"
            go._internal.context.Context__removechild._removeChild((@:checkr _c ?? throw "null pointer dereference").context, go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })));
        };
    }
    @:keep
    @:tdfield
    static public function string( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>):go.GoString {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L525"
        return (go._internal.context.Context__contextname._contextName((@:checkr _c ?? throw "null pointer dereference").context) + (".WithCancel" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _propagateCancel( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>, _parent:go._internal.context.Context_context.Context, _child:go._internal.context.Context_t_canceler.T_canceler):Void {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        (@:checkr _c ?? throw "null pointer dereference").context = _parent;
        var _done = _parent.done();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L461"
        if (_done == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L462"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L465"
        {
            var __select__ = true;
            var __c__0 = null;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = _done;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__0.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L468"
                            _child._cancel(false, _parent.err(), go._internal.context.Context_cause.cause(_parent));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L469"
                            return;
                        };
                    };
                } else {
                    __select__ = false;
                    {};
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L473"
        {
            var __tmp__ = go._internal.context.Context__parentcancelctx._parentCancelCtx(_parent), _p:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L475"
                (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L476"
                if ((@:checkr _p ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L478"
                    _child._cancel(false, (@:checkr _p ?? throw "null pointer dereference")._err, (@:checkr _p ?? throw "null pointer dereference")._cause);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L480"
                    if ((@:checkr _p ?? throw "null pointer dereference")._children == null) {
                        (@:checkr _p ?? throw "null pointer dereference")._children = (({
                            final x = new go.GoMap.GoObjectMap<go._internal.context.Context_t_canceler.T_canceler, go._internal.context.Context_t__struct_23.T__struct_23>();
                            x.t = new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelerdott_canceler.__type__godot_internaldotcontextdotContext_t_cancelerdotT_canceler);
                            x.__defaultValue__ = () -> ({  } : go._internal.context.Context_t__struct_23.T__struct_23);
                            {};
                            cast x;
                        } : go.GoMap<go._internal.context.Context_t_canceler.T_canceler, go._internal.context.Context_t__struct_23.T__struct_23>) : go.GoMap<go._internal.context.Context_t_canceler.T_canceler, go._internal.context.Context_t__struct_23.T__struct_23>);
                    };
                    (@:checkr _p ?? throw "null pointer dereference")._children[_child] = ({  } : go._internal.context.Context_t__struct_23.T__struct_23);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L485"
                (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L486"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L489"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _parent;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_contextdotcontext.__type__godot_internaldotcontextdotContext_contextdotContext)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_afterfuncerdott_afterfuncer.__type__godot_internaldotcontextdotContext_t_afterfuncerdotT_afterFuncer) : go._internal.context.Context_t_afterfuncer.T_afterFuncer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.context.Context_t_afterfuncer.T_afterFuncer), _1 : false };
            }, _a = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L491"
                (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
                var _stop = (_a.afterFunc(function():Void {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L493"
                    _child._cancel(false, _parent.err(), go._internal.context.Context_cause.cause(_parent));
                }) : () -> Bool);
                (@:checkr _c ?? throw "null pointer dereference").context = go.Go.asInterface(({ context : _parent, _stop : _stop } : go._internal.context.Context_t_stopctx.T_stopCtx), _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_stopctxdott_stopctx.__type__godot_internaldotcontextdotContext_t_stopctxdotT_stopCtx);
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L499"
                (@:checkr _c ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L500"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L503"
        go._internal.context.Context__goroutines._goroutines.add((1 : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L504"
        go.Go.routine(() -> ({
            var a = function():Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L505"
                {
                    var __select__ = true;
                    var __c__0 = null;
var __c__1 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = _parent.done();
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L507"
                                    _child._cancel(false, _parent.err(), go._internal.context.Context_cause.cause(_parent));
                                };
                            };
                        } else if ({
                            if (__c__1 == null) {
                                __c__1 = _child.done();
                            };
                            __c__1 != null && __c__1.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__1.__get__();
                                {};
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
__c__1.__reset__();
                };
            };
            a();
        }));
    }
    @:keep
    @:tdfield
    static public function err( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>):go.Error {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L449"
        (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
        var _err = ((@:checkr _c ?? throw "null pointer dereference")._err : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L451"
        (@:checkr _c ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L452"
        return _err;
    }
    @:keep
    @:tdfield
    static public function done( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>):go.Chan<go._internal.context.Context_t__struct_23.T__struct_23> {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _d = ((@:checkr _c ?? throw "null pointer dereference")._done.load() : go.AnyInterface);
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L435"
            if (({
                final value = _d;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L436"
                return (go.Go.typeAssert(_d, go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) })) : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L438"
            (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            _d = (@:checkr _c ?? throw "null pointer dereference")._done.load();
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L441"
            if (({
                final value = _d;
                (value == null || (value : Dynamic).__nil__);
            })) {
                _d = new go.AnyInterface((new go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>(0, () -> ({  } : go._internal.context.Context_t__struct_23.T__struct_23)) : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) })));
                //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L443"
                (@:checkr _c ?? throw "null pointer dereference")._done.store(_d);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L445"
            {
                final __ret__:go.Chan<go._internal.context.Context_t__struct_23.T__struct_23> = (go.Go.typeAssert(_d, go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) })) : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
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
                return (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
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
                return (null : go.Chan<go._internal.context.Context_t__struct_23.T__struct_23>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function value( _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx>, _key:go.AnyInterface):go.AnyInterface {
        @:recv var _c:go.Ref<go._internal.context.Context_t_cancelctx.T_cancelCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L427"
        if (_key == (new go.AnyInterface(go.Go.pointer(go._internal.context.Context__cancelctxkey._cancelCtxKey).value, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }))))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L428"
            return new go.AnyInterface(go.Go.asInterface(_c, _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_cancelctxdott_cancelctx.__type__godot_internaldotcontextdotContext_t_cancelctxdotT_cancelCtx })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L430"
        return go._internal.context.Context__value._value((@:checkr _c ?? throw "null pointer dereference").context, _key);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_cancelctx.T_cancelCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
