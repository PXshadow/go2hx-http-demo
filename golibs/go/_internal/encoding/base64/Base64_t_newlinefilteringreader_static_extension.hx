package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.encoding.base64.Base64.T_newlineFilteringReader_asInterface) class T_newlineFilteringReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.encoding.base64.Base64_t_newlinefilteringreader.T_newlineFilteringReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.encoding.base64.Base64_t_newlinefilteringreader.T_newlineFilteringReader> = _r;
        var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._wrapped.read(_p), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L597"
        while ((_n > (0 : go.GoInt) : Bool)) {
            var _offset = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L599"
            if ((_p.__slice__(0, _n) : go.Slice<go.GoUInt8>) != null) for (_i => _b in (_p.__slice__(0, _n) : go.Slice<go.GoUInt8>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L600"
                if (((_b != (13 : go.GoUInt8)) && (_b != (10 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L601"
                    if (_i != (_offset)) {
                        _p[(_offset : go.GoInt)] = _b;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L604"
                    _offset++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L607"
            if ((_offset > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L608"
                return { _0 : _offset, _1 : _err };
            };
            {
                var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._wrapped.read(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L613"
        return { _0 : _n, _1 : _err };
    }
}
