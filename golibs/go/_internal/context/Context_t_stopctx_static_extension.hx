package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_stopCtx_asInterface) class T_stopCtx_static_extension {
    @:embedded
    @:embeddededffieldsffun
    public static function value( __self__:go._internal.context.Context_t_stopctx.T_stopCtx, _0:go.AnyInterface):go.AnyInterface return @:_5 __self__.value(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_stopctx.T_stopCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_stopctx.T_stopCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_stopctx.T_stopCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
