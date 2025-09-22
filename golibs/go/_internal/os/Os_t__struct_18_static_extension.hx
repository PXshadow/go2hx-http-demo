package go._internal.os;
@:keep @:allow(go._internal.os.Os.T__struct_18_asInterface) class T__struct_18_static_extension {
    @:embedded
    @:localembedfields
    public static function _unlockSlow( __self__:go._internal.os.Os_t__struct_18.T__struct_18, _0:go.GoInt32):Void return @:check32 __self__.mutex._unlockSlow(_0);
    @:embedded
    @:localembedfields
    public static function _lockSlow( __self__:go._internal.os.Os_t__struct_18.T__struct_18):Void return @:check32 __self__.mutex._lockSlow();
    @:embedded
    @:localembedfields
    public static function unlock( __self__:go._internal.os.Os_t__struct_18.T__struct_18):Void return @:check32 __self__.mutex.unlock();
    @:embedded
    @:localembedfields
    public static function tryLock( __self__:go._internal.os.Os_t__struct_18.T__struct_18):Bool return @:check32 __self__.mutex.tryLock();
    @:embedded
    @:localembedfields
    public static function lock( __self__:go._internal.os.Os_t__struct_18.T__struct_18):Void return @:check32 __self__.mutex.lock();
}
