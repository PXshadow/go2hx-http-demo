package go._internal.os;
@:structInit @:using(go._internal.os.Os_process_static_extension.Process_static_extension) @:using(go._internal.os.Os_process_static_extension.Process_static_extension) class Process {
    public var pid : go.GoInt = 0;
    public var _handle : go.GoUIntptr = new go.GoUIntptr(0);
    public var _isdone : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _sigMu : go._internal.sync.Sync_rwmutex.RWMutex = ({} : go._internal.sync.Sync_rwmutex.RWMutex);
    public function new(?pid:go.GoInt, ?_handle:go.GoUIntptr, ?_isdone:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_sigMu:go._internal.sync.Sync_rwmutex.RWMutex) {
        if (pid != null) this.pid = pid;
        if (_handle != null) this._handle = _handle;
        if (_isdone != null) this._isdone = _isdone;
        if (_sigMu != null) this._sigMu = _sigMu;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "pid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_handle", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "_isdone", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false }, { name : "_sigMu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_rwmutexdotrwmutex.__type__godot_internaldotsyncdotSync_rwmutexdotRWMutex }, optional : false }])));
    public function __copy__() {
        return new Process(pid, _handle, _isdone, _sigMu);
    }
}
