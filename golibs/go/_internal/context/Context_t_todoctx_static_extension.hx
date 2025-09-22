package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_todoCtx_asInterface) class T_todoCtx_static_extension {
    @:keep
    @:tdfield
    static public function string( _:go._internal.context.Context_t_todoctx.T_todoCtx):go.GoString {
        @:recv var _:go._internal.context.Context_t_todoctx.T_todoCtx = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L204"
        return ("context.TODO" : go.GoString);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function value( __self__:go._internal.context.Context_t_todoctx.T_todoCtx, _0:go.AnyInterface):go.AnyInterface return @:_5 __self__.value(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_todoctx.T_todoCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_todoctx.T_todoCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_todoctx.T_todoCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
