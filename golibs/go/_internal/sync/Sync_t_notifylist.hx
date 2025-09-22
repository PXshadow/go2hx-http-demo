package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_notifylist_static_extension.T_notifyList_static_extension) @:using(go._internal.sync.Sync_t_notifylist_static_extension.T_notifyList_static_extension) class T_notifyList {
    public var _wait : go.GoUInt32 = 0;
    public var _notify : go.GoUInt32 = 0;
    public var _lock : go.GoUIntptr = new go.GoUIntptr(0);
    public var _head : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var _tail : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public function new(?_wait:go.GoUInt32, ?_notify:go.GoUInt32, ?_lock:go.GoUIntptr, ?_head:go._internal.unsafe.Unsafe.UnsafePointer, ?_tail:go._internal.unsafe.Unsafe.UnsafePointer) {
        if (_wait != null) this._wait = _wait;
        if (_notify != null) this._notify = _notify;
        if (_lock != null) this._lock = _lock;
        if (_head != null) this._head = _head;
        if (_tail != null) this._tail = _tail;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wait", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_notify", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_lock", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "_head", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "_tail", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }])));
    public function __copy__() {
        return new T_notifyList(_wait, _notify, _lock, _head, _tail);
    }
}
