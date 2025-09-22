package go._internal.syscall;
@:interface typedef Conn = go.StructType & {
    /**
        * SyscallConn returns a raw network connection.
        
        
    **/
    @:interfacetypeffun
    public dynamic function syscallConn():{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; };
};
