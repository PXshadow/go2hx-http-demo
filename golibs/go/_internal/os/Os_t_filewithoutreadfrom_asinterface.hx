package go._internal.os;
class T_fileWithoutReadFrom_asInterface {
    @:keep
    public dynamic function readFrom(_0:go._internal.os.Os_t_filewithoutreadfrom.T_fileWithoutReadFrom):Void @:_0 __self__.value.readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _wrapErr(_0:go.GoString, _1:go.Error):go.Error return @:_0 __self__.value._wrapErr(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _setWriteDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _setReadDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _setDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value._setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _seek(_0:go.GoInt64, _1:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._seek(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readdir(_0:go.GoInt, _1:go._internal.os.Os_t_readdirmode.T_readdirMode):{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _2 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _3 : go.Error; } return @:_0 __self__.value._readdir(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readFrom(_0:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : Bool; var _2 : go.Error; } return @:_0 __self__.value._readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._read(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _pwrite(_0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._pwrite(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _pread(_0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._pread(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _close():go.Error return @:_0 __self__.value._close();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _chmod(_0:go._internal.io.fs.Fs_filemode.FileMode):go.Error return @:_0 __self__.value._chmod(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _checkValid(_0:go.GoString):go.Error return @:_0 __self__.value._checkValid(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function writeString(_0:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function writeAt(_0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeAt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function truncate(_0:go.GoInt64):go.Error return @:_0 __self__.value.truncate(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function syscallConn():{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } return @:_0 __self__.value.syscallConn();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function sync():go.Error return @:_0 __self__.value.sync();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function stat():{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return @:_0 __self__.value.stat();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setWriteDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setReadDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function seek(_0:go.GoInt64, _1:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readdirnames(_0:go.GoInt):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_0 __self__.value.readdirnames(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readdir(_0:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; } return @:_0 __self__.value.readdir(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readDir(_0:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return @:_0 __self__.value.readDir(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readAt(_0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readAt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function fd():go.GoUIntptr return @:_0 __self__.value.fd();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function chown(_0:go.GoInt, _1:go.GoInt):go.Error return @:_0 __self__.value.chown(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function chmod(_0:go._internal.io.fs.Fs_filemode.FileMode):go.Error return @:_0 __self__.value.chmod(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function chdir():go.Error return @:_0 __self__.value.chdir();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.os.Os_t_filewithoutreadfrompointer.T_fileWithoutReadFromPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
