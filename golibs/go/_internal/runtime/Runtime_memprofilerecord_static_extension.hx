package go._internal.runtime;
@:keep @:allow(go._internal.runtime.Runtime.MemProfileRecord_asInterface) class MemProfileRecord_static_extension {
    @:keep
    @:tdfield
    static public function stack( _r:go.Ref<go._internal.runtime.Runtime_memprofilerecord.MemProfileRecord>):go.Slice<go.GoUIntptr> throw "MemProfileRecord:runtime.stack is not yet implemented";
    @:keep
    @:tdfield
    static public function inUseObjects( _r:go.Ref<go._internal.runtime.Runtime_memprofilerecord.MemProfileRecord>):go.GoInt64 throw "MemProfileRecord:runtime.inUseObjects is not yet implemented";
    @:keep
    @:tdfield
    static public function inUseBytes( _r:go.Ref<go._internal.runtime.Runtime_memprofilerecord.MemProfileRecord>):go.GoInt64 throw "MemProfileRecord:runtime.inUseBytes is not yet implemented";
}
