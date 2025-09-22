package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
class FD_asInterface {
    @:keep
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_offset, _whence);
    @:keep
    public dynamic function readDirent(_buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readDirent(_buf);
    @:keep
    public dynamic function fchdir():go.Error return @:_0 __self__.value.fchdir();
    @:keep
    public dynamic function rawWrite(_f:go.GoUIntptr -> Bool):go.Error return @:_0 __self__.value.rawWrite(_f);
    @:keep
    public dynamic function rawRead(_f:go.GoUIntptr -> Bool):go.Error return @:_0 __self__.value.rawRead(_f);
    @:keep
    public dynamic function writeOnce(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeOnce(_p);
    @:keep
    public dynamic function waitWrite():go.Error return @:_0 __self__.value.waitWrite();
    @:keep
    public dynamic function dup():{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_0 __self__.value.dup();
    @:keep
    public dynamic function fstat(_s:go.Ref<go._internal.syscall.Syscall_stat_t.Stat_t>):go.Error return @:_0 __self__.value.fstat(_s);
    @:keep
    public dynamic function fchmod(_mode:go.GoUInt32):go.Error return @:_0 __self__.value.fchmod(_mode);
    @:keep
    public dynamic function accept():{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.GoString; var _3 : go.Error; } return @:_0 __self__.value.accept();
    @:keep
    public dynamic function writeMsgInet6(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.writeMsgInet6(_p, _oob, _sa);
    @:keep
    public dynamic function writeMsgInet4(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.writeMsgInet4(_p, _oob, _sa);
    @:keep
    public dynamic function writeMsg(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.writeMsg(_p, _oob, _sa);
    @:keep
    public dynamic function writeTo(_p:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeTo(_p, _sa);
    @:keep
    public dynamic function writeToInet6(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeToInet6(_p, _sa);
    @:keep
    public dynamic function writeToInet4(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeToInet4(_p, _sa);
    @:keep
    public dynamic function pwrite(_p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.pwrite(_p, _off);
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function readMsgInet6(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa6:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value.readMsgInet6(_p, _oob, _flags, _sa6);
    @:keep
    public dynamic function readMsgInet4(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa4:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value.readMsgInet4(_p, _oob, _flags, _sa4);
    @:keep
    public dynamic function readMsg(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return @:_0 __self__.value.readMsg(_p, _oob, _flags);
    @:keep
    public dynamic function readFromInet6(_p:go.Slice<go.GoUInt8>, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readFromInet6(_p, _from);
    @:keep
    public dynamic function readFromInet4(_p:go.Slice<go.GoUInt8>, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readFromInet4(_p, _from);
    @:keep
    public dynamic function readFrom(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return @:_0 __self__.value.readFrom(_p);
    @:keep
    public dynamic function pread(_p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.pread(_p, _off);
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function setBlocking():go.Error return @:_0 __self__.value.setBlocking();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function _destroy():go.Error return @:_0 __self__.value._destroy();
    @:keep
    public dynamic function init(_net:go.GoString, _pollable:Bool):go.Error return @:_0 __self__.value.init(_net, _pollable);
    @:keep
    public dynamic function rawControl(_f:go.GoUIntptr -> Void):go.Error return @:_0 __self__.value.rawControl(_f);
    @:keep
    public dynamic function ftruncate(_size:go.GoInt64):go.Error return @:_0 __self__.value.ftruncate(_size);
    @:keep
    public dynamic function fchown(_uid:go.GoInt, _gid:go.GoInt):go.Error return @:_0 __self__.value.fchown(_uid, _gid);
    @:keep
    public dynamic function shutdown(_how:go.GoInt):go.Error return @:_0 __self__.value.shutdown(_how);
    @:keep
    public dynamic function _eofError(_n:go.GoInt, _err:go.Error):go.Error return @:_0 __self__.value._eofError(_n, _err);
    @:keep
    public dynamic function setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_t);
    @:keep
    public dynamic function setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_t);
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function _writeUnlock():Void @:_0 __self__.value._writeUnlock();
    @:keep
    public dynamic function _writeLock():go.Error return @:_0 __self__.value._writeLock();
    @:keep
    public dynamic function _readUnlock():Void @:_0 __self__.value._readUnlock();
    @:keep
    public dynamic function _readLock():go.Error return @:_0 __self__.value._readLock();
    @:keep
    public dynamic function _decref():go.Error return @:_0 __self__.value._decref();
    @:keep
    public dynamic function _incref():go.Error return @:_0 __self__.value._incref();
    @:keep
    public dynamic function fsync():go.Error return @:_0 __self__.value.fsync();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _init():Void @:_0 __self__.value._init();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.poll.Poll_fdpointer.FDPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
