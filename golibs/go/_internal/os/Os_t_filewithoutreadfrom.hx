package go._internal.os;
@:structInit @:using(go._internal.os.Os_t_filewithoutreadfrom_static_extension.T_fileWithoutReadFrom_static_extension) @:using(go._internal.os.Os_t_filewithoutreadfrom_static_extension.T_fileWithoutReadFrom_static_extension) class T_fileWithoutReadFrom {
    @:embedded
    public var file : go.Ref<go._internal.os.Os_file.File> = (null : go.Ref<go._internal.os.Os_file.File>);
    public function new(?file:go.Ref<go._internal.os.Os_file.File>) {
        if (file != null) this.file = file;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "file", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }) }, optional : false }])));
    public var chdir(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chdir():() -> go.Error return @:check32 this.file.chdir;
    public var chmod(get, never) : go._internal.io.fs.Fs_filemode.FileMode -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chmod():go._internal.io.fs.Fs_filemode.FileMode -> go.Error return @:check32 this.file.chmod;
    public var chown(get, never) : (go.GoInt, go.GoInt) -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_chown():(go.GoInt, go.GoInt) -> go.Error return @:check32 this.file.chown;
    public var close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_close():() -> go.Error return @:check32 this.file.close;
    public var fd(get, never) : () -> go.GoUIntptr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_fd():() -> go.GoUIntptr return @:check32 this.file.fd;
    public var name(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_name():() -> go.GoString return @:check32 this.file.name;
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file.read;
    public var readAt(get, never) : (go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readAt():(go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file.readAt;
    public var readDir(get, never) : go.GoInt -> { var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readDir():go.GoInt -> { var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return @:check32 this.file.readDir;
    public var readdir(get, never) : go.GoInt -> { var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readdir():go.GoInt -> { var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; } return @:check32 this.file.readdir;
    public var readdirnames(get, never) : go.GoInt -> { var _0 : go.Slice<go.GoString>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readdirnames():go.GoInt -> { var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:check32 this.file.readdirnames;
    public var seek(get, never) : (go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_seek():(go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.file.seek;
    public var setDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file.setDeadline;
    public var setReadDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setReadDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file.setReadDeadline;
    public var setWriteDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_setWriteDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file.setWriteDeadline;
    public var stat(get, never) : () -> { var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_stat():() -> { var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return @:check32 this.file.stat;
    public var sync(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_sync():() -> go.Error return @:check32 this.file.sync;
    public var syscallConn(get, never) : () -> { var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_syscallConn():() -> { var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } return @:check32 this.file.syscallConn;
    public var truncate(get, never) : go.GoInt64 -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_truncate():go.GoInt64 -> go.Error return @:check32 this.file.truncate;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file.write;
    public var writeAt(get, never) : (go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeAt():(go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file.writeAt;
    public var writeString(get, never) : go.GoString -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeString():go.GoString -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file.writeString;
    public var _checkValid(get, never) : go.GoString -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__checkValid():go.GoString -> go.Error return @:check32 this.file._checkValid;
    public var _chmod(get, never) : go._internal.io.fs.Fs_filemode.FileMode -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__chmod():go._internal.io.fs.Fs_filemode.FileMode -> go.Error return @:check32 this.file._chmod;
    public var _close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__close():() -> go.Error return @:check32 this.file._close;
    public var _pread(get, never) : (go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pread():(go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file._pread;
    public var _pwrite(get, never) : (go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pwrite():(go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file._pwrite;
    public var _read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file._read;
    public var _readFrom(get, never) : go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : Bool; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readFrom():go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : Bool; var _2 : go.Error; } return @:check32 this.file._readFrom;
    public var _readdir(get, never) : (go.GoInt, go._internal.os.Os_t_readdirmode.T_readdirMode) -> { var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _2 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _3 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readdir():(go.GoInt, go._internal.os.Os_t_readdirmode.T_readdirMode) -> { var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _2 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _3 : go.Error; } return @:check32 this.file._readdir;
    public var _seek(get, never) : (go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__seek():(go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.file._seek;
    public var _setDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__setDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file._setDeadline;
    public var _setReadDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__setReadDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file._setReadDeadline;
    public var _setWriteDeadline(get, never) : go._internal.time.Time_time.Time -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__setWriteDeadline():go._internal.time.Time_time.Time -> go.Error return @:check32 this.file._setWriteDeadline;
    public var _wrapErr(get, never) : (go.GoString, go.Error) -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__wrapErr():(go.GoString, go.Error) -> go.Error return @:check32 this.file._wrapErr;
    public var _write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.file._write;
    public function __copy__() {
        return new T_fileWithoutReadFrom(file);
    }
}
