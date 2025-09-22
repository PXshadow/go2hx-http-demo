package go._internal.internal.coverage.rtcov;
@:structInit @:using(go._internal.internal.coverage.rtcov.Rtcov_covcounterblob_static_extension.CovCounterBlob_static_extension) @:using(go._internal.internal.coverage.rtcov.Rtcov_covcounterblob_static_extension.CovCounterBlob_static_extension) class CovCounterBlob {
    public var counters : go.Pointer<go.GoUInt32> = (null : go.Pointer<go.GoUInt32>);
    public var len : go.GoUInt64 = 0;
    public function new(?counters:go.Pointer<go.GoUInt32>, ?len:go.GoUInt64) {
        if (counters != null) this.counters = counters;
        if (len != null) this.len = len;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "counters", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }) }, optional : false }, { name : "len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new CovCounterBlob(counters, len);
    }
}
