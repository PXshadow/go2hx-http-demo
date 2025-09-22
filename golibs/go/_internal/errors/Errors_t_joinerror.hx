package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
@:structInit @:using(go._internal.errors.Errors_t_joinerror_static_extension.T_joinError_static_extension) @:using(go._internal.errors.Errors_t_joinerror_static_extension.T_joinError_static_extension) class T_joinError {
    public var _errs : go.Slice<go.Error> = (null : go.Slice<go.Error>);
    public function new(?_errs:go.Slice<go.Error>) {
        if (_errs != null) this._errs = _errs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_errs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false }])));
    public function __copy__() {
        return new T_joinError(_errs);
    }
}
