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
@:structInit @:using(go._internal.encoding.asn1.Asn1_t_tagandlength_static_extension.T_tagAndLength_static_extension) @:using(go._internal.encoding.asn1.Asn1_t_tagandlength_static_extension.T_tagAndLength_static_extension) class T_tagAndLength {
    public var _class : go.GoInt = 0;
    public var _tag : go.GoInt = 0;
    public var _length : go.GoInt = 0;
    public var _isCompound : Bool = false;
    public function new(?_class:go.GoInt, ?_tag:go.GoInt, ?_length:go.GoInt, ?_isCompound:Bool) {
        if (_class != null) this._class = _class;
        if (_tag != null) this._tag = _tag;
        if (_length != null) this._length = _length;
        if (_isCompound != null) this._isCompound = _isCompound;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_class", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_tag", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_length", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_isCompound", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_tagAndLength(_class, _tag, _length, _isCompound);
    }
}
