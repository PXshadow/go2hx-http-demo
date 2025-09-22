package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep @:allow(go._internal.context.Context.T_valueCtx_asInterface) class T_valueCtx_static_extension {
    @:keep
    @:tdfield
    static public function value( _c:go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>, _key:go.AnyInterface):go.AnyInterface {
        @:recv var _c:go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L748"
        if ((@:checkr _c ?? throw "null pointer dereference")._key == (_key)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L749"
            return (@:checkr _c ?? throw "null pointer dereference")._val;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L751"
        return go._internal.context.Context__value._value((@:checkr _c ?? throw "null pointer dereference").context, _key);
    }
    @:keep
    @:tdfield
    static public function string( _c:go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx>):go.GoString {
        @:recv var _c:go.Ref<go._internal.context.Context_t_valuectx.T_valueCtx> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/context/context.go#L742"
        return (((((go._internal.context.Context__contextname._contextName((@:checkr _c ?? throw "null pointer dereference").context) + (".WithValue(type " : go.GoString)?.__copy__() : go.GoString) + (go._internal.internal.reflectlite.Reflectlite_typeof.typeOf((@:checkr _c ?? throw "null pointer dereference")._key).string() : go.GoString)?.__copy__() : go.GoString) + (", val " : go.GoString)?.__copy__() : go.GoString) + go._internal.context.Context__stringify._stringify((@:checkr _c ?? throw "null pointer dereference")._val)?.__copy__() : go.GoString) + (")" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:embedded
    @:embeddededffieldsffun
    public static function err( __self__:go._internal.context.Context_t_valuectx.T_valueCtx):go.Error return @:_5 __self__.err();
    @:embedded
    @:embeddededffieldsffun
    public static function done( __self__:go._internal.context.Context_t_valuectx.T_valueCtx):go.Chan<{ }> return @:_5 __self__.done();
    @:embedded
    @:embeddededffieldsffun
    public static function deadline( __self__:go._internal.context.Context_t_valuectx.T_valueCtx):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return @:_5 __self__.deadline();
}
