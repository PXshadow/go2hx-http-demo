package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:keep @:allow(go._internal.internal.poll.Poll.FD_asInterface) class FD_static_extension {
    @:keep
    @:tdfield
    static public function seek( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: seek";
    }
    @:keep
    @:tdfield
    static public function readDirent( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readDirent";
    }
    @:keep
    @:tdfield
    static public function fchdir( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: fchdir";
    }
    @:keep
    @:tdfield
    static public function rawWrite( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _f:go.GoUIntptr -> Bool):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: rawWrite";
    }
    @:keep
    @:tdfield
    static public function rawRead( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _f:go.GoUIntptr -> Bool):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: rawRead";
    }
    @:keep
    @:tdfield
    static public function writeOnce( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeOnce";
    }
    @:keep
    @:tdfield
    static public function waitWrite( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: waitWrite";
    }
    @:keep
    @:tdfield
    static public function dup( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: dup";
    }
    @:keep
    @:tdfield
    static public function fstat( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _s:go.Ref<go._internal.syscall.Syscall_stat_t.Stat_t>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: fstat";
    }
    @:keep
    @:tdfield
    static public function fchmod( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _mode:go.GoUInt32):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: fchmod";
    }
    @:keep
    @:tdfield
    static public function accept( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.GoString; var _3 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: accept";
    }
    @:keep
    @:tdfield
    static public function writeMsgInet6( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeMsgInet6";
    }
    @:keep
    @:tdfield
    static public function writeMsgInet4( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeMsgInet4";
    }
    @:keep
    @:tdfield
    static public function writeMsg( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeMsg";
    }
    @:keep
    @:tdfield
    static public function writeTo( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeTo";
    }
    @:keep
    @:tdfield
    static public function writeToInet6( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeToInet6";
    }
    @:keep
    @:tdfield
    static public function writeToInet4( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: writeToInet4";
    }
    @:keep
    @:tdfield
    static public function pwrite( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: pwrite";
    }
    @:keep
    @:tdfield
    static public function write( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: write";
    }
    @:keep
    @:tdfield
    static public function readMsgInet6( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa6:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readMsgInet6";
    }
    @:keep
    @:tdfield
    static public function readMsgInet4( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa4:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readMsgInet4";
    }
    @:keep
    @:tdfield
    static public function readMsg( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readMsg";
    }
    @:keep
    @:tdfield
    static public function readFromInet6( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readFromInet6";
    }
    @:keep
    @:tdfield
    static public function readFromInet4( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readFromInet4";
    }
    @:keep
    @:tdfield
    static public function readFrom( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: readFrom";
    }
    @:keep
    @:tdfield
    static public function pread( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: pread";
    }
    @:keep
    @:tdfield
    static public function read( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: read";
    }
    @:keep
    @:tdfield
    static public function setBlocking( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: setBlocking";
    }
    @:keep
    @:tdfield
    static public function close( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: close";
    }
    @:keep
    @:tdfield
    static public function _destroy( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _destroy";
    }
    @:keep
    @:tdfield
    static public function init( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _net:go.GoString, _pollable:Bool):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: init";
    }
    @:keep
    @:tdfield
    static public function rawControl( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _f:go.GoUIntptr -> Void):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: rawControl";
    }
    @:keep
    @:tdfield
    static public function ftruncate( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _size:go.GoInt64):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: ftruncate";
    }
    @:keep
    @:tdfield
    static public function fchown( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _uid:go.GoInt, _gid:go.GoInt):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: fchown";
    }
    @:keep
    @:tdfield
    static public function shutdown( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _how:go.GoInt):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: shutdown";
    }
    @:keep
    @:tdfield
    static public function _eofError( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _n:go.GoInt, _err:go.Error):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _eofError";
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: setWriteDeadline";
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: setReadDeadline";
    }
    @:keep
    @:tdfield
    static public function setDeadline( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: setDeadline";
    }
    @:keep
    @:tdfield
    static public function _writeUnlock( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):Void {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
    }
    @:keep
    @:tdfield
    static public function _writeLock( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _writeLock";
    }
    @:keep
    @:tdfield
    static public function _readUnlock( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):Void {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
    }
    @:keep
    @:tdfield
    static public function _readLock( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _readLock";
    }
    @:keep
    @:tdfield
    static public function _decref( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _decref";
    }
    @:keep
    @:tdfield
    static public function _incref( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: _incref";
    }
    @:keep
    @:tdfield
    static public function fsync( _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.internal.poll.Poll_fd.FD> = _fd;
        trace("funclit");
        throw "not implemented: fsync";
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _init( __self__:go._internal.internal.poll.Poll_fd.FD):Void return @:_5 __self__._init();
}
