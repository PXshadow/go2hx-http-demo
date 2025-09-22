package go._internal.os;
class T_dirFS_asInterface {
    @:keep
    public dynamic function _join(_name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value._join(_name);
    @:keep
    public dynamic function stat(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return @:_0 __self__.value.stat(_name);
    @:keep
    public dynamic function readDir(_name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return @:_0 __self__.value.readDir(_name);
    @:keep
    public dynamic function readFile(_name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readFile(_name);
    @:keep
    public dynamic function open(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; } return @:_0 __self__.value.open(_name);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_t_dirfspointer.T_dirFSPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
