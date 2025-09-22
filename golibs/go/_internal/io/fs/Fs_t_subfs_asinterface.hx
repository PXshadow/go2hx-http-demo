package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
class T_subFS_asInterface {
    @:keep
    public dynamic function sub(_dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; } return @:_0 __self__.value.sub(_dir);
    @:keep
    public dynamic function glob(_pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_0 __self__.value.glob(_pattern);
    @:keep
    public dynamic function readFile(_name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readFile(_name);
    @:keep
    public dynamic function readDir(_name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return @:_0 __self__.value.readDir(_name);
    @:keep
    public dynamic function open(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_file.File; var _1 : go.Error; } return @:_0 __self__.value.open(_name);
    @:keep
    public dynamic function _fixErr(_err:go.Error):go.Error return @:_0 __self__.value._fixErr(_err);
    @:keep
    public dynamic function _shorten(_name:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return @:_0 __self__.value._shorten(_name);
    @:keep
    public dynamic function _fullName(_op:go.GoString, _name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value._fullName(_op, _name);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.io.fs.Fs_t_subfspointer.T_subFSPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
