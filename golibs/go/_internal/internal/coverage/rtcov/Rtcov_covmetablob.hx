package go._internal.internal.coverage.rtcov;
@:structInit @:using(go._internal.internal.coverage.rtcov.Rtcov_covmetablob_static_extension.CovMetaBlob_static_extension) @:using(go._internal.internal.coverage.rtcov.Rtcov_covmetablob_static_extension.CovMetaBlob_static_extension) class CovMetaBlob {
    public var p : go.Pointer<go.GoUInt8> = (null : go.Pointer<go.GoUInt8>);
    public var len : go.GoUInt32 = 0;
    public var hash : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
    public var pkgPath : go.GoString = "";
    public var pkgID : go.GoInt = 0;
    public var counterMode : go.GoUInt8 = 0;
    public var counterGranularity : go.GoUInt8 = 0;
    public function new(?p:go.Pointer<go.GoUInt8>, ?len:go.GoUInt32, ?hash:go.GoArray<go.GoUInt8>, ?pkgPath:go.GoString, ?pkgID:go.GoInt, ?counterMode:go.GoUInt8, ?counterGranularity:go.GoUInt8) {
        if (p != null) this.p = p;
        if (len != null) this.len = len;
        if (hash != null) this.hash = hash;
        if (pkgPath != null) this.pkgPath = pkgPath;
        if (pkgID != null) this.pkgID = pkgID;
        if (counterMode != null) this.counterMode = counterMode;
        if (counterGranularity != null) this.counterGranularity = counterGranularity;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "hash", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) }, optional : false }, { name : "pkgPath", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "pkgID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "counterMode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "counterGranularity", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new CovMetaBlob(p, len, hash, pkgPath, pkgID, counterMode, counterGranularity);
    }
}
