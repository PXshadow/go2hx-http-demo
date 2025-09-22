package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
@:keep @:allow(go._internal.errors.Errors.T_joinError_asInterface) class T_joinError_static_extension {
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.errors.Errors_t_joinerror.T_joinError>):go.Slice<go.Error> {
        @:recv var _e:go.Ref<go._internal.errors.Errors_t_joinerror.T_joinError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L52"
        return (@:checkr _e ?? throw "null pointer dereference")._errs;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.errors.Errors_t_joinerror.T_joinError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.errors.Errors_t_joinerror.T_joinError> = _e;
        var _b:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L42"
        if ((@:checkr _e ?? throw "null pointer dereference")._errs != null) for (_i => _err in (@:checkr _e ?? throw "null pointer dereference")._errs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L43"
            if ((_i > (0 : go.GoInt) : Bool)) {
                _b = (_b.__append__((10 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            };
            _b = (_b.__append__(...(_err.error() : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L48"
        return (_b : go.GoString)?.__copy__();
    }
}
