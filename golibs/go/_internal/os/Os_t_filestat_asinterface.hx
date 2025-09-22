package go._internal.os;
class T_fileStat_asInterface {
    @:keep
    public dynamic function sys():go.AnyInterface return @:_0 __self__.value.sys();
    @:keep
    public dynamic function modTime():go._internal.time.Time_time.Time return @:_0 __self__.value.modTime();
    @:keep
    public dynamic function mode():go._internal.io.fs.Fs_filemode.FileMode return @:_0 __self__.value.mode();
    @:keep
    public dynamic function size():go.GoInt64 return @:_0 __self__.value.size();
    @:keep
    public dynamic function isDir():Bool return @:_0 __self__.value.isDir();
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_t_filestatpointer.T_fileStatPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
