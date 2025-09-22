package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:structInit @:using(go._internal.internal.poll.Poll_t_fdmutex_static_extension.T_fdMutex_static_extension) @:using(go._internal.internal.poll.Poll_t_fdmutex_static_extension.T_fdMutex_static_extension) class T_fdMutex {
    public var _state : go.GoUInt64 = 0;
    public var _rsema : go.GoUInt32 = 0;
    public var _wsema : go.GoUInt32 = 0;
    public function new(?_state:go.GoUInt64, ?_rsema:go.GoUInt32, ?_wsema:go.GoUInt32) {
        if (_state != null) this._state = _state;
        if (_rsema != null) this._rsema = _rsema;
        if (_wsema != null) this._wsema = _wsema;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_state", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_rsema", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_wsema", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_fdMutex(_state, _rsema, _wsema);
    }
}
