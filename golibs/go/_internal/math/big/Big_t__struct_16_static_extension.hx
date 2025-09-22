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
@:keep @:allow(go._internal.math.big.Big.T__struct_16_asInterface) class T__struct_16_static_extension {
    @:embedded
    @:localembedfields
    public static function _unlockSlow( __self__:go._internal.math.big.Big_t__struct_16.T__struct_16, _0:go.GoInt32):Void return @:check32 __self__.mutex._unlockSlow(_0);
    @:embedded
    @:localembedfields
    public static function _lockSlow( __self__:go._internal.math.big.Big_t__struct_16.T__struct_16):Void return @:check32 __self__.mutex._lockSlow();
    @:embedded
    @:localembedfields
    public static function unlock( __self__:go._internal.math.big.Big_t__struct_16.T__struct_16):Void return @:check32 __self__.mutex.unlock();
    @:embedded
    @:localembedfields
    public static function tryLock( __self__:go._internal.math.big.Big_t__struct_16.T__struct_16):Bool return @:check32 __self__.mutex.tryLock();
    @:embedded
    @:localembedfields
    public static function lock( __self__:go._internal.math.big.Big_t__struct_16.T__struct_16):Void return @:check32 __self__.mutex.lock();
}
