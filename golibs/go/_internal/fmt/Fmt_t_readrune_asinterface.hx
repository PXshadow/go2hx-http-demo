package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
class T_readRune_asInterface {
    @:keep
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:keep
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:keep
    public dynamic function _readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; } return @:_0 __self__.value._readByte();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.fmt.Fmt_t_readrunepointer.T_readRunePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
