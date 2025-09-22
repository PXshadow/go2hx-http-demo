package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
@:structInit @:using(go._internal.encoding.asn1.Asn1_rawvalue_static_extension.RawValue_static_extension) @:using(go._internal.encoding.asn1.Asn1_rawvalue_static_extension.RawValue_static_extension) class RawValue {
    public var class_ : go.GoInt = 0;
    public var tag : go.GoInt = 0;
    public var isCompound : Bool = false;
    public var bytes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var fullBytes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?class_:go.GoInt, ?tag:go.GoInt, ?isCompound:Bool, ?bytes:go.Slice<go.GoUInt8>, ?fullBytes:go.Slice<go.GoUInt8>) {
        if (class_ != null) this.class_ = class_;
        if (tag != null) this.tag = tag;
        if (isCompound != null) this.isCompound = isCompound;
        if (bytes != null) this.bytes = bytes;
        if (fullBytes != null) this.fullBytes = fullBytes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "class_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "tag", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "isCompound", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "fullBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new RawValue(class_, tag, isCompound, bytes, fullBytes);
    }
}
