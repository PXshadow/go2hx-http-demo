package go._internal.os;
@:keep @:allow(go._internal.os.Os.File_asInterface) class File_static_extension {
    @:keep
    @:tdfield
    static public function stat( _f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        return { _0 : go.Go.asInterface(new go._internal.os.Os_t_filestat.T_fileStat(@:privateAccess _f._file._name)), _1 : null };
    }
    @:keep
    @:tdfield
    static public function _readFrom( _f:go.Ref<go._internal.os.Os_file.File>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : Bool; var _2 : go.Error; } throw "File:os._readFrom is not yet implemented";
    @:keep
    @:tdfield
    static public function _seek( _f:go.Ref<go._internal.os.Os_file.File>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } throw "File:os._seek is not yet implemented";
    @:keep
    @:tdfield
    static public function fd( _f:go.Ref<go._internal.os.Os_file.File>):go.GoUIntptr throw "File:os.fd is not yet implemented";
    @:keep
    @:tdfield
    static public function _checkValid( _f:go.Ref<go._internal.os.Os_file.File>, _op:go.GoString):go.Error throw "File:os._checkValid is not yet implemented";
    @:keep
    @:tdfield
    static public function _setWriteDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os._setWriteDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function _setReadDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os._setReadDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function _setDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os._setDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function chdir( _f:go.Ref<go._internal.os.Os_file.File>):go.Error throw "File:os.chdir is not yet implemented";
    @:keep
    @:tdfield
    static public function sync( _f:go.Ref<go._internal.os.Os_file.File>):go.Error throw "File:os.sync is not yet implemented";
    @:keep
    @:tdfield
    static public function truncate( _f:go.Ref<go._internal.os.Os_file.File>, _size:go.GoInt64):go.Error {
        #if (sys || hxnodejs) {
            @:privateAccess _f.mutex.acquire();
            @:privateAccess _f._output.flush();
            @:privateAccess _f._output.close();
            final bytes = _size == 0 ? haxe.io.Bytes.alloc(0) : sys.io.File.getBytes(@:privateAccess _f._file._name);
            sys.io.File.saveBytes(@:privateAccess _f._file._name, bytes.sub(0, (_size : go.GoInt).toBasic()));
            @:privateAccess _f._output = sys.io.File.write(@:privateAccess _f._file._name);
            @:privateAccess _f.mutex.release();
        } #else null #end;
        return null;
    }
    @:keep
    @:tdfield
    static public function chown( _f:go.Ref<go._internal.os.Os_file.File>, _uid:go.GoInt, _gid:go.GoInt):go.Error throw "File:os.chown is not yet implemented";
    @:keep
    @:tdfield
    static public function _chmod( _f:go.Ref<go._internal.os.Os_file.File>, _mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error throw "File:os._chmod is not yet implemented";
    @:keep
    @:tdfield
    static public function _pwrite( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } throw "File:os._pwrite is not yet implemented";
    @:keep
    @:tdfield
    static public function _write( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } throw "File:os._write is not yet implemented";
    @:keep
    @:tdfield
    static public function _pread( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } throw "File:os._pread is not yet implemented";
    @:keep
    @:tdfield
    static public function _read( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } throw "File:os._read is not yet implemented";
    @:keep
    @:tdfield
    static public function close( _f:go.Ref<go._internal.os.Os_file.File>):go.Error {
        @:privateAccess _f.mutex.acquire();
        @:privateAccess _f._output?.flush();
        @:privateAccess _f._input?.close();
        @:privateAccess _f._output?.close();
        @:privateAccess _f.mutex.release();
        return null;
    }
    @:keep
    @:tdfield
    static public function syscallConn( _f:go.Ref<go._internal.os.Os_file.File>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } throw "File:os.syscallConn is not yet implemented";
    @:keep
    @:tdfield
    static public function setWriteDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os.setWriteDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function setReadDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os.setReadDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function setDeadline( _f:go.Ref<go._internal.os.Os_file.File>, _t:go._internal.time.Time_time.Time):go.Error throw "File:os.setDeadline is not yet implemented";
    @:keep
    @:tdfield
    static public function chmod( _f:go.Ref<go._internal.os.Os_file.File>, _mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error throw "File:os.chmod is not yet implemented";
    @:keep
    @:tdfield
    static public function _wrapErr( _f:go.Ref<go._internal.os.Os_file.File>, _op:go.GoString, _err:go.Error):go.Error throw "File:os._wrapErr is not yet implemented";
    @:keep
    @:tdfield
    static public function writeString( _f:go.Ref<go._internal.os.Os_file.File>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return _f.write(_s);
    @:keep
    @:tdfield
    static public function seek( _f:go.Ref<go._internal.os.Os_file.File>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        #if eval {
            trace("not supported on eval target");
            return { _0 : 0, _1 : null };
        } #else null #end;
        #if (sys || hxnodejs) {
            @:privateAccess _f.mutex.acquire();
            final input:sys.io.FileInput = cast @:privateAccess _f._input;
            final pos = sys.io.FileSeek.createByIndex(_whence.toBasic());
            @:privateAccess input.seek(_offset.toBasic().low, pos);
            @:privateAccess _f.mutex.release();
            return { _0 : input.tell(), _1 : null };
        } #else null #end;
        trace("not supported on non sys target");
        return { _0 : 0, _1 : null };
    }
    @:keep
    @:tdfield
    static public function writeAt( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            if (_b.length == 0) return { _0 : 0, _1 : null };
            @:privateAccess _f.mutex.acquire();
            try {
                var t = 0;
                #if !eval {
                    t = @:privateAccess cast(_f._output, sys.io.FileOutput).tell();
                    @:privateAccess cast(_f._output, sys.io.FileOutput).seek(_off.toBasic().low, sys.io.FileSeek.SeekBegin);
                } #else null #end;
                final b = _b.toBytes();
                final i = @:privateAccess _f._output.writeBytes(b, 0, b.length);
                #if !eval {
                    @:privateAccess cast(_f._output, sys.io.FileOutput).seek(t, sys.io.FileSeek.SeekBegin);
                } #else null #end;
                @:privateAccess _f._output.flush();
                @:privateAccess _f.mutex.release();
                return { _0 : i, _1 : null };
            } catch(e) {
                @:privateAccess _f.mutex.release();
                return { _0 : 0, _1 : go._internal.errors.Errors_new_.new_("File.writeAt failed: " + e) };
            };
        } #else null #end;
        trace("not supported on non sys target");
        return { _0 : 0, _1 : null };
    }
    @:keep
    @:tdfield
    static public function write( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        if (_b.length == 0) {
            return { _0 : 0, _1 : null };
        };
        @:privateAccess _f.mutex.acquire();
        final b = _b.toBytes();
        final i = @:privateAccess _f._output.writeBytes(b, 0, b.length);
        @:privateAccess _f.mutex.release();
        if (i != b.length) return { _0 : i, _1 : go._internal.errors.Errors_new_.new_("invalid write") };
        return { _0 : i, _1 : null };
    }
    @:keep
    @:tdfield
    static public function readFrom( _f:go.Ref<go._internal.os.Os_file.File>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        final data = go._internal.io.Io_readall.readAll(_r);
        if (data._1 != null) return { _0 : 0, _1 : data._1 };
        final obj = _f.write(data._0);
        return { _0 : obj._0, _1 : obj._1 };
    }
    @:keep
    @:tdfield
    static public function readAt( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            if (_b.length == 0) return { _0 : 0, _1 : null };
            @:privateAccess _f.mutex.acquire();
            try {
                var offset = _off.toBasic().low;
                final b = _b.toBytes();
                var t = 0;
                #if !eval {
                    t = @:privateAccess cast(_f._input, sys.io.FileInput).tell();
                    @:privateAccess cast(_f._input, sys.io.FileInput).seek(offset, sys.io.FileSeek.SeekBegin);
                } #else null #end;
                var n = @:privateAccess _f._input.readBytes(b, 0, b.length);
                #if !eval {
                    @:privateAccess cast(_f._input, sys.io.FileInput).seek(t, sys.io.FileSeek.SeekBegin);
                } #else null #end;
                if (_b.__bytes__ != null) {
                    _b.__bytes__.blit(_b.__offset__, b, 0, _b.length);
                } else {
                    for (i in 0 ... _b.length) _b.__vector__.set(_b.__offset__ + i, b.get(i));
                };
                var err = null;
                if (n < b.length) {
                    err = go._internal.io.Io_eof.eOF;
                };
                @:privateAccess _f.mutex.release();
                return { _0 : n, _1 : err };
            } catch(e) {
                @:privateAccess _f.mutex.release();
                return { _0 : 0, _1 : go._internal.errors.Errors_new_.new_("File.readAt failed: " + e) };
            };
        } #else null #end;
        trace("not supported on non sys target");
        return { _0 : 0, _1 : null };
    }
    @:keep
    @:tdfield
    static public function read( _f:go.Ref<go._internal.os.Os_file.File>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:privateAccess _f.mutex.acquire();
        final b = @:privateAccess _b.toBytes();
        var i = 0;
        try {
            i = @:privateAccess _f._input.readBytes(b, 0, b.length);
        } catch(e:haxe.io.Eof) {
            @:privateAccess _f.mutex.release();
            return { _0 : 0, _1 : go._internal.io.Io_eof.eOF };
        };
        if (_b.__bytes__ != null) {
            _b.__bytes__.blit(_b.__offset__, b, 0, _b.length);
        } else {
            for (i in 0 ... _b.length) _b.__vector__.set(_b.__offset__ + i, b.get(i));
        };
        @:privateAccess _f.mutex.release();
        return { _0 : i, _1 : null };
    }
    @:keep
    @:tdfield
    static public function name( _f:go.Ref<go._internal.os.Os_file.File>):go.GoString {
        return _f._file._name;
    }
    @:keep
    @:tdfield
    static public function _readdir( _f:go.Ref<go._internal.os.Os_file.File>, _n:go.GoInt, _mode:go._internal.os.Os_t_readdirmode.T_readdirMode):{ var _0 : go.Slice<go.GoString>; var _1 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _2 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _3 : go.Error; } throw "File:os._readdir is not yet implemented";
    @:keep
    @:tdfield
    static public function readDir( _f:go.Ref<go._internal.os.Os_file.File>, _n:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        final tuple = go._internal.os.Os_readdir.readDir(_f.name());
        if (tuple._1 != null) return tuple;
        if (_n >= 0) return { _0 : tuple._0.__slice__(0, _n), _1 : null };
        return tuple;
    }
    @:keep
    @:tdfield
    static public function readdirnames( _f:go.Ref<go._internal.os.Os_file.File>, _n:go.GoInt):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        #if (sys || hxnodejs) {
            if (sys.FileSystem.isDirectory(_f._file._name)) {
                var paths = sys.FileSystem.readDirectory(_f._file._name);
                if (_n >= 0) {
                    paths = paths.slice(0, _n);
                };
                final slice:go.Slice<go.GoString> = paths.map(path -> return (path : go.GoString));
                return { _0 : slice, _1 : null };
            };
            return { _0 : [], _1 : go._internal.errors.Errors_new_.new_("File.writeAt readDirNames: invalid") };
        } #else null #end;
        trace("not supported on non sys target");
        return { _0 : [], _1 : go._internal.errors.Errors_new_.new_("File.writeAt readDirNames: invalid") };
    }
    @:keep
    @:tdfield
    static public function readdir( _f:go.Ref<go._internal.os.Os_file.File>, _n:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; } throw "File:os.readdir is not yet implemented";
    @:embedded
    @:embeddededffieldsffun
    public static function _close( __self__:go._internal.os.Os_file.File):go.Error return @:_5 __self__._close();
}
