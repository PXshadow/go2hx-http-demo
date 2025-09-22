package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
@:keep @:allow(go._internal.math.big.Big.T_byteReader_asInterface) class T_byteReader_static_extension {
    @:keep
    @:tdfield
    static public function unreadByte( _r:go._internal.math.big.Big_t_bytereader.T_byteReader):go.Error {
        @:recv var _r:go._internal.math.big.Big_t_bytereader.T_byteReader = _r?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L228"
        return _r.unreadRune();
    }
    @:keep
    @:tdfield
    static public function readByte( _r:go._internal.math.big.Big_t_bytereader.T_byteReader):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        @:recv var _r:go._internal.math.big.Big_t_bytereader.T_byteReader = _r?.__copy__();
        var __tmp__ = _r.readRune(), _ch:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L221"
        if (((_size != (1 : go.GoInt)) && (_err == null) : Bool)) {
            _err = go._internal.fmt.Fmt_errorf.errorf(("invalid rune %#U" : go.GoString), new go.AnyInterface(_ch, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int32_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L224"
        return { _0 : (_ch : go.GoUInt8), _1 : _err };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function width( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader):{ var _0 : go.GoInt; var _1 : Bool; } return @:_5 __self__.width();
    @:embedded
    @:embeddededffieldsffun
    public static function unreadRune( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader):go.Error return @:_5 __self__.unreadRune();
    @:embedded
    @:embeddededffieldsffun
    public static function token( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader, _0:Bool, _1:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.token(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function skipSpace( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader):Void return @:_5 __self__.skipSpace();
    @:embedded
    @:embeddededffieldsffun
    public static function readRune( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_5 __self__.readRune();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.math.big.Big_t_bytereader.T_byteReader, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
}
