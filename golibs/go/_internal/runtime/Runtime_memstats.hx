package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_memstats_static_extension.MemStats_static_extension) @:using(go._internal.runtime.Runtime_memstats_static_extension.MemStats_static_extension) class MemStats {
    public var alloc : go.GoUInt64 = 0;
    public var totalAlloc : go.GoUInt64 = 0;
    public var sys : go.GoUInt64 = 0;
    public var lookups : go.GoUInt64 = 0;
    public var mallocs : go.GoUInt64 = 0;
    public var frees : go.GoUInt64 = 0;
    public var heapAlloc : go.GoUInt64 = 0;
    public var heapSys : go.GoUInt64 = 0;
    public var heapIdle : go.GoUInt64 = 0;
    public var heapInuse : go.GoUInt64 = 0;
    public var heapReleased : go.GoUInt64 = 0;
    public var heapObjects : go.GoUInt64 = 0;
    public var stackInuse : go.GoUInt64 = 0;
    public var stackSys : go.GoUInt64 = 0;
    public var mSpanInuse : go.GoUInt64 = 0;
    public var mSpanSys : go.GoUInt64 = 0;
    public var mCacheInuse : go.GoUInt64 = 0;
    public var mCacheSys : go.GoUInt64 = 0;
    public var buckHashSys : go.GoUInt64 = 0;
    public var gCSys : go.GoUInt64 = 0;
    public var otherSys : go.GoUInt64 = 0;
    public var nextGC : go.GoUInt64 = 0;
    public var lastGC : go.GoUInt64 = 0;
    public var pauseTotalNs : go.GoUInt64 = 0;
    public var pauseNs : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(256, 256).__setNumber64__();
    public var pauseEnd : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(256, 256).__setNumber64__();
    public var numGC : go.GoUInt32 = 0;
    public var numForcedGC : go.GoUInt32 = 0;
    public var gCCPUFraction : go.GoFloat64 = 0;
    public var enableGC : Bool = false;
    public var debugGC : Bool = false;
    public var bySize : go.GoArray<{ var size : go.GoUInt32; var mallocs : go.GoUInt64; var frees : go.GoUInt64; }> = new go.GoArray<{ var size : go.GoUInt32; var mallocs : go.GoUInt64; var frees : go.GoUInt64; }>(61, 61, ...[for (i in 0 ... (61 > 61 ? 61 : 61 : go.GoInt).toBasic()) { size : (0 : go.GoUInt32), mallocs : (0 : go.GoUInt64), frees : (0 : go.GoUInt64) }]);
    public function new(?alloc:go.GoUInt64, ?totalAlloc:go.GoUInt64, ?sys:go.GoUInt64, ?lookups:go.GoUInt64, ?mallocs:go.GoUInt64, ?frees:go.GoUInt64, ?heapAlloc:go.GoUInt64, ?heapSys:go.GoUInt64, ?heapIdle:go.GoUInt64, ?heapInuse:go.GoUInt64, ?heapReleased:go.GoUInt64, ?heapObjects:go.GoUInt64, ?stackInuse:go.GoUInt64, ?stackSys:go.GoUInt64, ?mSpanInuse:go.GoUInt64, ?mSpanSys:go.GoUInt64, ?mCacheInuse:go.GoUInt64, ?mCacheSys:go.GoUInt64, ?buckHashSys:go.GoUInt64, ?gCSys:go.GoUInt64, ?otherSys:go.GoUInt64, ?nextGC:go.GoUInt64, ?lastGC:go.GoUInt64, ?pauseTotalNs:go.GoUInt64, ?pauseNs:go.GoArray<go.GoUInt64>, ?pauseEnd:go.GoArray<go.GoUInt64>, ?numGC:go.GoUInt32, ?numForcedGC:go.GoUInt32, ?gCCPUFraction:go.GoFloat64, ?enableGC:Bool, ?debugGC:Bool, ?bySize:go.GoArray<{ var size : go.GoUInt32; var mallocs : go.GoUInt64; var frees : go.GoUInt64; }>) {
        if (alloc != null) this.alloc = alloc;
        if (totalAlloc != null) this.totalAlloc = totalAlloc;
        if (sys != null) this.sys = sys;
        if (lookups != null) this.lookups = lookups;
        if (mallocs != null) this.mallocs = mallocs;
        if (frees != null) this.frees = frees;
        if (heapAlloc != null) this.heapAlloc = heapAlloc;
        if (heapSys != null) this.heapSys = heapSys;
        if (heapIdle != null) this.heapIdle = heapIdle;
        if (heapInuse != null) this.heapInuse = heapInuse;
        if (heapReleased != null) this.heapReleased = heapReleased;
        if (heapObjects != null) this.heapObjects = heapObjects;
        if (stackInuse != null) this.stackInuse = stackInuse;
        if (stackSys != null) this.stackSys = stackSys;
        if (mSpanInuse != null) this.mSpanInuse = mSpanInuse;
        if (mSpanSys != null) this.mSpanSys = mSpanSys;
        if (mCacheInuse != null) this.mCacheInuse = mCacheInuse;
        if (mCacheSys != null) this.mCacheSys = mCacheSys;
        if (buckHashSys != null) this.buckHashSys = buckHashSys;
        if (gCSys != null) this.gCSys = gCSys;
        if (otherSys != null) this.otherSys = otherSys;
        if (nextGC != null) this.nextGC = nextGC;
        if (lastGC != null) this.lastGC = lastGC;
        if (pauseTotalNs != null) this.pauseTotalNs = pauseTotalNs;
        if (pauseNs != null) this.pauseNs = pauseNs;
        if (pauseEnd != null) this.pauseEnd = pauseEnd;
        if (numGC != null) this.numGC = numGC;
        if (numForcedGC != null) this.numForcedGC = numForcedGC;
        if (gCCPUFraction != null) this.gCCPUFraction = gCCPUFraction;
        if (enableGC != null) this.enableGC = enableGC;
        if (debugGC != null) this.debugGC = debugGC;
        if (bySize != null) this.bySize = bySize;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "alloc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "totalAlloc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "sys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "lookups", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mallocs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "frees", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapAlloc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapIdle", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapInuse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapReleased", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "heapObjects", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "stackInuse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "stackSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mSpanInuse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mSpanSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mCacheInuse", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mCacheSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "buckHashSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "gCSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "otherSys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "nextGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "lastGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "pauseTotalNs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "pauseNs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 256) }, optional : false },
{ name : "pauseEnd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 256) }, optional : false },
{ name : "numGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "numForcedGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "gCCPUFraction", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(float64_kind) }, optional : false },
{ name : "enableGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "debugGC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "bySize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.structType([{ name : "size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "mallocs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "frees", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }]) }, 61) }, optional : false }])));
    public function __copy__() {
        return new MemStats(
alloc,
totalAlloc,
sys,
lookups,
mallocs,
frees,
heapAlloc,
heapSys,
heapIdle,
heapInuse,
heapReleased,
heapObjects,
stackInuse,
stackSys,
mSpanInuse,
mSpanSys,
mCacheInuse,
mCacheSys,
buckHashSys,
gCSys,
otherSys,
nextGC,
lastGC,
pauseTotalNs,
pauseNs,
pauseEnd,
numGC,
numForcedGC,
gCCPUFraction,
enableGC,
debugGC,
bySize);
    }
}
