package go._internal.net.http.httptrace;
import go._internal.context.Context;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.net.http.httptrace.Httptrace_gotconninfo_static_extension.GotConnInfo_static_extension) @:using(go._internal.net.http.httptrace.Httptrace_gotconninfo_static_extension.GotConnInfo_static_extension) class GotConnInfo {
    public var conn : go._internal.net.Net_conn.Conn = (null : go._internal.net.Net_conn.Conn);
    public var reused : Bool = false;
    public var wasIdle : Bool = false;
    public var idleTime : go._internal.time.Time_duration.Duration = ((0 : go.GoInt64) : go._internal.time.Time_duration.Duration);
    public function new(?conn:go._internal.net.Net_conn.Conn, ?reused:Bool, ?wasIdle:Bool, ?idleTime:go._internal.time.Time_duration.Duration) {
        if (conn != null) this.conn = conn;
        if (reused != null) this.reused = reused;
        if (wasIdle != null) this.wasIdle = wasIdle;
        if (idleTime != null) this.idleTime = idleTime;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "conn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn }, optional : false }, { name : "reused", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "wasIdle", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "idleTime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_durationdotduration.__type__godot_internaldottimedotTime_durationdotDuration }, optional : false }])));
    public function __copy__() {
        return new GotConnInfo(conn, reused, wasIdle, idleTime);
    }
}
