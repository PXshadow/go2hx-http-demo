package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:structInit @:using(go._internal.internal.poll.Poll_fd_static_extension.FD_static_extension) @:using(go._internal.internal.poll.Poll_fd_static_extension.FD_static_extension) class FD {
    public var _fdmu : go._internal.internal.poll.Poll_t_fdmutex.T_fdMutex = ({} : go._internal.internal.poll.Poll_t_fdmutex.T_fdMutex);
    public var sysfd : go.GoInt = 0;
    @:embedded
    public var sysFile : go._internal.internal.poll.Poll_sysfile.SysFile = ({} : go._internal.internal.poll.Poll_sysfile.SysFile);
    public var _pd : go._internal.internal.poll.Poll_t_polldesc.T_pollDesc = ({} : go._internal.internal.poll.Poll_t_polldesc.T_pollDesc);
    public var _csema : go.GoUInt32 = 0;
    public var _isBlocking : go.GoUInt32 = 0;
    public var isStream : Bool = false;
    public var zeroReadIsEOF : Bool = false;
    public var _isFile : Bool = false;
    public function new(?_fdmu:go._internal.internal.poll.Poll_t_fdmutex.T_fdMutex, ?sysfd:go.GoInt, ?sysFile:go._internal.internal.poll.Poll_sysfile.SysFile, ?_pd:go._internal.internal.poll.Poll_t_polldesc.T_pollDesc, ?_csema:go.GoUInt32, ?_isBlocking:go.GoUInt32, ?isStream:Bool, ?zeroReadIsEOF:Bool, ?_isFile:Bool) {
        if (_fdmu != null) this._fdmu = _fdmu;
        if (sysfd != null) this.sysfd = sysfd;
        if (sysFile != null) this.sysFile = sysFile;
        if (_pd != null) this._pd = _pd;
        if (_csema != null) this._csema = _csema;
        if (_isBlocking != null) this._isBlocking = _isBlocking;
        if (isStream != null) this.isStream = isStream;
        if (zeroReadIsEOF != null) this.zeroReadIsEOF = zeroReadIsEOF;
        if (_isFile != null) this._isFile = _isFile;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fdmu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_t_fdmutexdott_fdmutex.__type__godot_internaldotinternaldotpolldotPoll_t_fdmutexdotT_fdMutex }, optional : false }, { name : "sysfd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "sysFile", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_sysfiledotsysfile.__type__godot_internaldotinternaldotpolldotPoll_sysfiledotSysFile }, optional : false }, { name : "_pd", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_t_polldescdott_polldesc.__type__godot_internaldotinternaldotpolldotPoll_t_polldescdotT_pollDesc }, optional : false }, { name : "_csema", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_isBlocking", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "isStream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "zeroReadIsEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_isFile", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public var _init(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__init():() -> Void return @:check32 this.sysFile._init;
    public function __copy__() {
        return new FD(_fdmu, sysfd, sysFile, _pd, _csema, _isBlocking, isStream, zeroReadIsEOF, _isFile);
    }
}
