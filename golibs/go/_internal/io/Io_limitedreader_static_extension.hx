package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.LimitedReader_asInterface) class LimitedReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _l:go.Ref<go._internal.io.Io_limitedreader.LimitedReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.io.Io_limitedreader.LimitedReader> = _l;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L474"
        if (((@:checkr _l ?? throw "null pointer dereference").n <= (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L475"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L477"
        if (((_p.length : go.GoInt64) > (@:checkr _l ?? throw "null pointer dereference").n : Bool)) {
            _p = (_p.__slice__((0 : go.GoInt), (@:checkr _l ?? throw "null pointer dereference").n) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference").r.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        (@:checkr _l ?? throw "null pointer dereference").n = ((@:checkr _l ?? throw "null pointer dereference").n - ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L482"
        return { _0 : _n, _1 : _err };
    }
}
