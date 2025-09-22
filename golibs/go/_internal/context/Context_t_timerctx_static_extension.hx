package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_timerCtx_asInterface) class T_timerCtx_static_extension {
    @:keep
    @:tdfield
    static public function _cancel( _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>, _removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void {
        @:recv var _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L661"
        (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._cancel(false, _err, _cause);
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L662"
        if (_removeFromParent) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L664"
            go._internal.context.Context__removechild._removeChild((@:checkr _c ?? throw "null pointer dereference")._cancelCtx.context, go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontextdotcontext_t_timerctxdott_timerctx.__type__godot_internaldotcontextdotContext_t_timerctxdotT_timerCtx })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L666"
        (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L667"
        if (({
            final value = (@:checkr _c ?? throw "null pointer dereference")._timer;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L668"
            (@:checkr _c ?? throw "null pointer dereference")._timer.stop();
            (@:checkr _c ?? throw "null pointer dereference")._timer = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L671"
        (@:checkr _c ?? throw "null pointer dereference")._cancelCtx._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function string( _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>):go.GoString {
        @:recv var _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L655"
        return (((((go._internal.context.Context__contextname._contextName((@:checkr _c ?? throw "null pointer dereference")._cancelCtx.context) + (".WithDeadline(" : go.GoString)?.__copy__() : go.GoString) + ((@:checkr _c ?? throw "null pointer dereference")._deadline.string() : go.GoString)?.__copy__() : go.GoString) + (" [" : go.GoString)?.__copy__() : go.GoString) + (go._internal.time.Time_until.until((@:checkr _c ?? throw "null pointer dereference")._deadline?.__copy__()).string() : go.GoString)?.__copy__() : go.GoString) + ("])" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function deadline( _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx>):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } {
        @:recv var _c:go.Ref<go._internal.context.Context_t_timerctx.T_timerCtx> = _c;
        var _deadline = ({} : go._internal.time.Time_time.Time), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L651"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } = { _0 : (@:checkr _c ?? throw "null pointer dereference")._deadline?.__copy__(), _1 : true };
            _deadline = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _propagateCancel( __self__:go._internal.context.Context_t_timerctx.T_timerCtx, _0:go._internal.context.Context_context.Context, _1:go._internal.context.Context_t_canceler.T_canceler):Void return @:_5 __self__._propagateCancel(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function value( __self__:go._internal.context.Context_t_timerctx.T_timerCtx, _0:go.AnyInterface):go.AnyInterface return @:_5 __self__.value(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_timerctx.T_timerCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_timerctx.T_timerCtx):go.Chan<{ }> return @:_5 __self__.done();
}
