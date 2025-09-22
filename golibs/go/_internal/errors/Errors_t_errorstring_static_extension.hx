package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
@:keep @:allow(go._internal.errors.Errors.T_errorString_asInterface) class T_errorString_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.errors.Errors_t_errorstring.T_errorString>):go.GoString {
        @:recv var _e:go.Ref<go._internal.errors.Errors_t_errorstring.T_errorString> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/errors.go#L71"
        return (@:checkr _e ?? throw "null pointer dereference")._s?.__copy__();
    }
}
