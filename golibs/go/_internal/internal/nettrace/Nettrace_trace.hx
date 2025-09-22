package go._internal.internal.nettrace;
@:structInit @:using(go._internal.internal.nettrace.Nettrace_trace_static_extension.Trace_static_extension) @:using(go._internal.internal.nettrace.Nettrace_trace_static_extension.Trace_static_extension) class Trace {
    public var dNSStart : go.GoString -> Void = null;
    public var dNSDone : (go.Slice<go.AnyInterface>, Bool, go.Error) -> Void = null;
    public var connectStart : (go.GoString, go.GoString) -> Void = null;
    public var connectDone : (go.GoString, go.GoString, go.Error) -> Void = null;
    public function new(?dNSStart:go.GoString -> Void, ?dNSDone:(go.Slice<go.AnyInterface>, Bool, go.Error) -> Void, ?connectStart:(go.GoString, go.GoString) -> Void, ?connectDone:(go.GoString, go.GoString, go.Error) -> Void) {
        if (dNSStart != null) this.dNSStart = dNSStart;
        if (dNSDone != null) this.dNSDone = dNSDone;
        if (connectStart != null) this.connectStart = connectStart;
        if (connectDone != null) this.connectDone = connectDone;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dNSStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "dNSDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }), go._internal.internal.reflect.GoType.basic(bool_kind), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "connectStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "connectDone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.basic(string_kind), _internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new Trace(dNSStart, dNSDone, connectStart, connectDone);
    }
}
