package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_blockprofilerecord_static_extension.BlockProfileRecord_static_extension) @:using(go._internal.runtime.Runtime_blockprofilerecord_static_extension.BlockProfileRecord_static_extension) class BlockProfileRecord {
    public var count : go.GoInt64 = 0;
    public var cycles : go.GoInt64 = 0;
    @:embedded
    public var stackRecord : go._internal.runtime.Runtime_stackrecord.StackRecord = ({} : go._internal.runtime.Runtime_stackrecord.StackRecord);
    public function new(?count:go.GoInt64, ?cycles:go.GoInt64, ?stackRecord:go._internal.runtime.Runtime_stackrecord.StackRecord) {
        if (count != null) this.count = count;
        if (cycles != null) this.cycles = cycles;
        if (stackRecord != null) this.stackRecord = stackRecord;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "count", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "cycles", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "stackRecord", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_stackrecorddotstackrecord.__type__godot_internaldotruntimedotRuntime_stackrecorddotStackRecord }, optional : false }])));
    public var stack(get, never) : () -> go.Slice<go.GoUIntptr>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_stack():() -> go.Slice<go.GoUIntptr> return @:check32 this.stackRecord.stack;
    public function __copy__() {
        return new BlockProfileRecord(count, cycles, stackRecord);
    }
}
