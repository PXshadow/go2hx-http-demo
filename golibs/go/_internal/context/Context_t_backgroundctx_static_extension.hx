package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_backgroundCtx_asInterface) class T_backgroundCtx_static_extension {
    @:keep
    @:tdfield
    static public function string( _:go._internal.context.Context_t_backgroundctx.T_backgroundCtx):go.GoString {
        @:recv var _:go._internal.context.Context_t_backgroundctx.T_backgroundCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L198"
        return ("context.Background" : go.GoString);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function value( __self__:go._internal.context.Context_t_backgroundctx.T_backgroundCtx, _0:go.AnyInterface):go.AnyInterface return @:_5 __self__.value(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_backgroundctx.T_backgroundCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_backgroundctx.T_backgroundCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_backgroundctx.T_backgroundCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
