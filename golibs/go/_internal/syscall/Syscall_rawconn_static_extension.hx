package go._internal.syscall;
@:keep class RawConn_static_extension {
    @:interfacetypeffun
    static public function write(t:go._internal.syscall.Syscall_rawconn.RawConn, _f:go.GoUIntptr -> Bool):go.Error return t.write(_f);
    @:interfacetypeffun
    static public function read(t:go._internal.syscall.Syscall_rawconn.RawConn, _f:go.GoUIntptr -> Bool):go.Error return t.read(_f);
    @:interfacetypeffun
    static public function control(t:go._internal.syscall.Syscall_rawconn.RawConn, _f:go.GoUIntptr -> Void):go.Error return t.control(_f);
}
