package go._internal.math.bits;
@:keep @:allow(go._internal.math.bits.Bits.T_errorString_asInterface) class T_errorString_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.math.bits.Bits_t_errorstring.T_errorString):go.GoString {
        @:recv var _e:go._internal.math.bits.Bits_t_errorstring.T_errorString = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits_errors_bootstrap.go#L18"
        return (("runtime error: " : go.GoString) + (_e : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function runtimeError( _e:go._internal.math.bits.Bits_t_errorstring.T_errorString):Void {
        @:recv var _e:go._internal.math.bits.Bits_t_errorstring.T_errorString = _e;
    }
}
