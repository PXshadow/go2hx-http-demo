package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_teeReader_asInterface) class T_teeReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _t:go.Ref<go._internal.io.Io_t_teereader.T_teeReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.io.Io_t_teereader.T_teeReader> = _t;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = (@:checkr _t ?? throw "null pointer dereference")._r.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L621"
        if ((_n > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L622"
            {
                var __tmp__ = (@:checkr _t ?? throw "null pointer dereference")._w.write((_p.__slice__(0, _n) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L623"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L626"
        return { _0 : _n, _1 : _err };
    }
}
