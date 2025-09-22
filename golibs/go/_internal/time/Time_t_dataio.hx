package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_t_dataio_static_extension.T_dataIO_static_extension) @:using(go._internal.time.Time_t_dataio_static_extension.T_dataIO_static_extension) class T_dataIO {
    public var _p : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _error : Bool = false;
    public function new(?_p:go.Slice<go.GoUInt8>, ?_error:Bool) {
        if (_p != null) this._p = _p;
        if (_error != null) this._error = _error;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_error", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dataIO(_p, _error);
    }
}
