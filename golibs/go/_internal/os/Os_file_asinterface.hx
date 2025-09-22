package go._internal.os;
class File_asInterface {
    @:keep
    public dynamic function stat():{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return @:_0 __self__.value.stat();
    @:keep
    public dynamic function _readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : Bool; var _2 : go.Error; } return @:_0 __self__.value._readFrom(_r);
    @:keep
    public dynamic function _seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._seek(_offset, _whence);
    @:keep
    public dynamic function fd():go.GoUIntptr return @:_0 __self__.value.fd();
    @:keep
    public dynamic function _checkValid(_op:go.GoString):go.Error return @:_0 __self__.value._checkValid(_op);
    @:keep
    public dynamic function _setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setWriteDeadline(_t);
    @:keep
    public dynamic function _setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setReadDeadline(_t);
    @:keep
    public dynamic function _setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setDeadline(_t);
    @:keep
    public dynamic function chdir():go.Error return @:_0 __self__.value.chdir();
    @:keep
    public dynamic function sync():go.Error return @:_0 __self__.value.sync();
    @:keep
    public dynamic function truncate(_size:go.GoInt64):go.Error return @:_0 __self__.value.truncate(_size);
    @:keep
    public dynamic function chown(_uid:go.GoInt, _gid:go.GoInt):go.Error return @:_0 __self__.value.chown(_uid, _gid);
    @:keep
    public dynamic function _chmod(_mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error return @:_0 __self__.value._chmod(_mode);
    @:keep
    public dynamic function _pwrite(_b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._pwrite(_b, _off);
    @:keep
    public dynamic function _write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_b);
    @:keep
    public dynamic function _pread(_b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._pread(_b, _off);
    @:keep
    public dynamic function _read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._read(_b);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function syscallConn():{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } return @:_0 __self__.value.syscallConn();
    @:keep
    public dynamic function setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_t);
    @:keep
    public dynamic function setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_t);
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function chmod(_mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error return @:_0 __self__.value.chmod(_mode);
    @:keep
    public dynamic function _wrapErr(_op:go.GoString, _err:go.Error):go.Error return @:_0 __self__.value._wrapErr(_op, _err);
    @:keep
    public dynamic function writeString(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_s);
    @:keep
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_offset, _whence);
    @:keep
    public dynamic function writeAt(_b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeAt(_b, _off);
    @:keep
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_b);
    @:keep
    public dynamic function readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_r);
    @:keep
    public dynamic function readAt(_b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readAt(_b, _off);
    @:keep
    public dynamic function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_b);
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    @:keep
    public dynamic function _readdir(_n:go.GoInt, _mode:go._internal.os.Os_t_readdirmode.T_readdirMode):{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _2 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _3 : go.Error; } return @:_0 __self__.value._readdir(_n, _mode);
    @:keep
    public dynamic function readDir(_n:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return @:_0 __self__.value.readDir(_n);
    @:keep
    public dynamic function readdirnames(_n:go.GoInt):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_0 __self__.value.readdirnames(_n);
    @:keep
    public dynamic function readdir(_n:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; } return @:_0 __self__.value.readdir(_n);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _close():go.Error return @:_0 __self__.value._close();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_filepointer.FilePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
