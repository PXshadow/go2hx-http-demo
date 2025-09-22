package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_header_static_extension.T_header_static_extension) @:using(_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_header_static_extension.T_header_static_extension) class T_header {
    public var _id : go.GoUInt16 = 0;
    public var _bits : go.GoUInt16 = 0;
    public var _questions : go.GoUInt16 = 0;
    public var _answers : go.GoUInt16 = 0;
    public var _authorities : go.GoUInt16 = 0;
    public var _additionals : go.GoUInt16 = 0;
    public function new(?_id:go.GoUInt16, ?_bits:go.GoUInt16, ?_questions:go.GoUInt16, ?_answers:go.GoUInt16, ?_authorities:go.GoUInt16, ?_additionals:go.GoUInt16) {
        if (_id != null) this._id = _id;
        if (_bits != null) this._bits = _bits;
        if (_questions != null) this._questions = _questions;
        if (_answers != null) this._answers = _answers;
        if (_authorities != null) this._authorities = _authorities;
        if (_additionals != null) this._additionals = _additionals;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_bits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_questions", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_answers", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_authorities", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_additionals", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }])));
    public function __copy__() {
        return new T_header(_id, _bits, _questions, _answers, _authorities, _additionals);
    }
}
