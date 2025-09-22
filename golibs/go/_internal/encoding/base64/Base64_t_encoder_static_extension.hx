package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.encoding.base64.Base64.T_encoder_asInterface) class T_encoder_static_extension {
    @:keep
    @:tdfield
    static public function close( _e:go.Ref<go._internal.encoding.base64.Base64_t_encoder.T_encoder>):go.Error {
        @:recv var _e:go.Ref<go._internal.encoding.base64.Base64_t_encoder.T_encoder> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L260"
        if ((((@:checkr _e ?? throw "null pointer dereference")._err == null) && ((@:checkr _e ?? throw "null pointer dereference")._nbuf > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L261"
            (@:checkr _e ?? throw "null pointer dereference")._enc.encode(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0) : go.Slice<go.GoUInt8>), ((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _e ?? throw "null pointer dereference")._nbuf) : go.Slice<go.GoUInt8>));
            {
                var __tmp__ = (@:checkr _e ?? throw "null pointer dereference")._w.write(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0, (@:checkr _e ?? throw "null pointer dereference")._enc.encodedLen((@:checkr _e ?? throw "null pointer dereference")._nbuf)) : go.Slice<go.GoUInt8>));
                (@:checkr _e ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            (@:checkr _e ?? throw "null pointer dereference")._nbuf = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L265"
        return (@:checkr _e ?? throw "null pointer dereference")._err;
    }
    @:keep
    @:tdfield
    static public function write( _e:go.Ref<go._internal.encoding.base64.Base64_t_encoder.T_encoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _e:go.Ref<go._internal.encoding.base64.Base64_t_encoder.T_encoder> = _e;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L211"
        if ((@:checkr _e ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L212"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _e ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L216"
        if (((@:checkr _e ?? throw "null pointer dereference")._nbuf > (0 : go.GoInt) : Bool)) {
            var _i:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L218"
            {
                _i = (0 : go.GoInt);
                while (((_i < (_p.length) : Bool) && ((@:checkr _e ?? throw "null pointer dereference")._nbuf < (3 : go.GoInt) : Bool) : Bool)) {
                    (@:checkr _e ?? throw "null pointer dereference")._buf[((@:checkr _e ?? throw "null pointer dereference")._nbuf : go.GoInt)] = _p[(_i : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L220"
                    (@:checkr _e ?? throw "null pointer dereference")._nbuf++;
                    _i++;
                };
            };
            _n = (_n + (_i) : go.GoInt);
            _p = (_p.__slice__(_i) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L224"
            if (((@:checkr _e ?? throw "null pointer dereference")._nbuf < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L225"
                return { _0 : _n, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L227"
            (@:checkr _e ?? throw "null pointer dereference")._enc.encode(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0) : go.Slice<go.GoUInt8>), ((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L228"
            {
                {
                    var __tmp__ = (@:checkr _e ?? throw "null pointer dereference")._w.write(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    (@:checkr _e ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
                if ((@:checkr _e ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L229"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _e ?? throw "null pointer dereference")._err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            (@:checkr _e ?? throw "null pointer dereference")._nbuf = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L235"
        while (((_p.length) >= (3 : go.GoInt) : Bool)) {
            var _nn = (768 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L237"
            if ((_nn > (_p.length) : Bool)) {
                _nn = (_p.length);
                _nn = (_nn - ((_nn % (3 : go.GoInt) : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L241"
            (@:checkr _e ?? throw "null pointer dereference")._enc.encode(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__(0) : go.Slice<go.GoUInt8>), (_p.__slice__(0, _nn) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L242"
            {
                {
                    var __tmp__ = (@:checkr _e ?? throw "null pointer dereference")._w.write(((@:checkr _e ?? throw "null pointer dereference")._out.__slice__((0 : go.GoInt), ((_nn / (3 : go.GoInt) : go.GoInt) * (4 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
                    (@:checkr _e ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
                if ((@:checkr _e ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L243"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _e ?? throw "null pointer dereference")._err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            _n = (_n + (_nn) : go.GoInt);
            _p = (_p.__slice__(_nn) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L250"
        ((@:checkr _e ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_p);
        (@:checkr _e ?? throw "null pointer dereference")._nbuf = (_p.length);
        _n = (_n + ((_p.length)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L253"
        return { _0 : _n, _1 : _err };
    }
}
