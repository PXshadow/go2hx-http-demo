package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_afterFuncCtx_asInterface) class T_afterFuncCtx_static_extension {
    @:keep
    @:tdfield
    static public function _cancel( _a:go.Ref<go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx>, _removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void {
        @:recv var _a:go.Ref<go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx> = _a;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L338"
        (@:checkr _a ?? throw "null pointer dereference")._cancelCtx._cancel(false, _err, _cause);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L339"
        if (_removeFromParent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L340"
            go._internal.context.Context__removechild._removeChild((@:checkr _a ?? throw "null pointer dereference")._cancelCtx.context, go.Go.asInterface(_a, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_afterfuncctxdott_afterfuncctx.__type__godot_internaldotcontextdotContext_t_afterfuncctxdotT_afterFuncCtx })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L342"
        (@:checkr _a ?? throw "null pointer dereference")._once.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L343"
            {
                {};
                go.Go.routine(() -> (@:checkr _a ?? throw "null pointer dereference")._f());
            };
        });
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _propagateCancel( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx, _0:go._internal.context.Context_context.Context, _1:go._internal.context.Context_t_canceler.T_canceler):Void return @:_5 __self__._propagateCancel(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function value( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx, _0:go.AnyInterface):go.AnyInterface return @:_5 __self__.value(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function string( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx):go.GoString return @:_5 __self__.string();
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_afterfuncctx.T_afterFuncCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
