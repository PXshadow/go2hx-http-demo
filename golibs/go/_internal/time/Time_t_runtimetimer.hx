package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_t_runtimetimer_static_extension.T_runtimeTimer_static_extension) @:using(go._internal.time.Time_t_runtimetimer_static_extension.T_runtimeTimer_static_extension) class T_runtimeTimer {
    public var _pp : go.GoUIntptr = new go.GoUIntptr(0);
    public var _when : go.GoInt64 = 0;
    public var _period : go.GoInt64 = 0;
    public var _f : (go.AnyInterface, go.GoUIntptr) -> Void = null;
    public var _arg : go.AnyInterface = (null : go.AnyInterface);
    public var _seq : go.GoUIntptr = new go.GoUIntptr(0);
    public var _nextwhen : go.GoInt64 = 0;
    public var _status : go.GoUInt32 = 0;
    public function new(?_pp:go.GoUIntptr, ?_when:go.GoInt64, ?_period:go.GoInt64, ?_f:(go.AnyInterface, go.GoUIntptr) -> Void, ?_arg:go.AnyInterface, ?_seq:go.GoUIntptr, ?_nextwhen:go.GoInt64, ?_status:go.GoUInt32) {
        if (_pp != null) this._pp = _pp;
        if (_when != null) this._when = _when;
        if (_period != null) this._period = _period;
        if (_f != null) this._f = _f;
        if (_arg != null) this._arg = _arg;
        if (_seq != null) this._seq = _seq;
        if (_nextwhen != null) this._nextwhen = _nextwhen;
        if (_status != null) this._status = _status;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_pp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "_when", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_period", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_f", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.interfaceType(true, []), go._internal.internal.reflect.GoType.basic(uintptr_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_arg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_seq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "_nextwhen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_status", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_runtimeTimer(_pp, _when, _period, _f, _arg, _seq, _nextwhen, _status);
    }
}
