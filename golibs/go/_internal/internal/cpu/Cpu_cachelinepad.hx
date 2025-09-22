package go._internal.internal.cpu;
@:structInit @:using(go._internal.internal.cpu.Cpu_cachelinepad_static_extension.CacheLinePad_static_extension) @:using(go._internal.internal.cpu.Cpu_cachelinepad_static_extension.CacheLinePad_static_extension) class CacheLinePad {
    @:optional
    public var __0 : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
    public function new(?__0:go.GoArray<go.GoUInt8>) {
        if (__0 != null) this.__0 = __0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 64) }, optional : false }])));
    public function __copy__() {
        return new CacheLinePad(__0);
    }
}
