package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.encoding.base64.Base64.T_decoder_asInterface) class T_decoder_static_extension {
    @:keep
    @:tdfield
    static public function read( _d:go.Ref<go._internal.encoding.base64.Base64_t_decoder.T_decoder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.encoding.base64.Base64_t_decoder.T_decoder> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L418"
        if ((((@:checkr _d ?? throw "null pointer dereference")._out.length) > (0 : go.GoInt) : Bool)) {
            _n = _p.__copyTo__((@:checkr _d ?? throw "null pointer dereference")._out);
            (@:checkr _d ?? throw "null pointer dereference")._out = ((@:checkr _d ?? throw "null pointer dereference")._out.__slice__(_n) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L421"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L424"
        if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L425"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L431"
        while ((((@:checkr _d ?? throw "null pointer dereference")._nbuf < (4 : go.GoInt) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._readErr == null) : Bool)) {
            var _nn = (((_p.length) / (3 : go.GoInt) : go.GoInt) * (4 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L433"
            if ((_nn < (4 : go.GoInt) : Bool)) {
                _nn = (4 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L436"
            if ((_nn > ((@:checkr _d ?? throw "null pointer dereference")._buf.length) : Bool)) {
                _nn = ((@:checkr _d ?? throw "null pointer dereference")._buf.length);
            };
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference")._r.read(((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__((@:checkr _d ?? throw "null pointer dereference")._nbuf, _nn) : go.Slice<go.GoUInt8>));
                _nn = @:tmpset0 __tmp__._0;
                (@:checkr _d ?? throw "null pointer dereference")._readErr = @:tmpset0 __tmp__._1;
            };
            (@:checkr _d ?? throw "null pointer dereference")._nbuf = ((@:checkr _d ?? throw "null pointer dereference")._nbuf + (_nn) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L443"
        if (((@:checkr _d ?? throw "null pointer dereference")._nbuf < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L444"
            if ((((@:checkr (@:checkr _d ?? throw "null pointer dereference")._enc ?? throw "null pointer dereference")._padChar == (-1 : go.GoInt32)) && ((@:checkr _d ?? throw "null pointer dereference")._nbuf > (0 : go.GoInt) : Bool) : Bool)) {
                var _nw:go.GoInt = (0 : go.GoInt);
                {
                    var __tmp__ = (@:checkr _d ?? throw "null pointer dereference")._enc.decode(((@:checkr _d ?? throw "null pointer dereference")._outbuf.__slice__(0) : go.Slice<go.GoUInt8>), ((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nbuf) : go.Slice<go.GoUInt8>));
                    _nw = @:tmpset0 __tmp__._0;
                    (@:checkr _d ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                };
                (@:checkr _d ?? throw "null pointer dereference")._nbuf = (0 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._out = ((@:checkr _d ?? throw "null pointer dereference")._outbuf.__slice__(0, _nw) : go.Slice<go.GoUInt8>);
                _n = _p.__copyTo__((@:checkr _d ?? throw "null pointer dereference")._out);
                (@:checkr _d ?? throw "null pointer dereference")._out = ((@:checkr _d ?? throw "null pointer dereference")._out.__slice__(_n) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L452"
                if (((_n > (0 : go.GoInt) : Bool) || ((_p.length) == ((0 : go.GoInt)) && (((@:checkr _d ?? throw "null pointer dereference")._out.length) > (0 : go.GoInt) : Bool) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L453"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L455"
                if ((@:checkr _d ?? throw "null pointer dereference")._err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L456"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            (@:checkr _d ?? throw "null pointer dereference")._err = (@:checkr _d ?? throw "null pointer dereference")._readErr;
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L460"
            if (((({
                final __t__ = (@:checkr _d ?? throw "null pointer dereference")._err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) && ((@:checkr _d ?? throw "null pointer dereference")._nbuf > (0 : go.GoInt) : Bool) : Bool)) {
                (@:checkr _d ?? throw "null pointer dereference")._err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L463"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _nr = (((@:checkr _d ?? throw "null pointer dereference")._nbuf / (4 : go.GoInt) : go.GoInt) * (4 : go.GoInt) : go.GoInt);
        var _nw = (((@:checkr _d ?? throw "null pointer dereference")._nbuf / (4 : go.GoInt) : go.GoInt) * (3 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L469"
        if ((_nw > (_p.length) : Bool)) {
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference")._enc.decode(((@:checkr _d ?? throw "null pointer dereference")._outbuf.__slice__(0) : go.Slice<go.GoUInt8>), ((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__(0, _nr) : go.Slice<go.GoUInt8>));
                _nw = @:tmpset0 __tmp__._0;
                (@:checkr _d ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            (@:checkr _d ?? throw "null pointer dereference")._out = ((@:checkr _d ?? throw "null pointer dereference")._outbuf.__slice__(0, _nw) : go.Slice<go.GoUInt8>);
            _n = _p.__copyTo__((@:checkr _d ?? throw "null pointer dereference")._out);
            (@:checkr _d ?? throw "null pointer dereference")._out = ((@:checkr _d ?? throw "null pointer dereference")._out.__slice__(_n) : go.Slice<go.GoUInt8>);
        } else {
            {
                var __tmp__ = (@:checkr _d ?? throw "null pointer dereference")._enc.decode(_p, ((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__(0, _nr) : go.Slice<go.GoUInt8>));
                _n = @:tmpset0 __tmp__._0;
                (@:checkr _d ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
        };
        (@:checkr _d ?? throw "null pointer dereference")._nbuf = ((@:checkr _d ?? throw "null pointer dereference")._nbuf - (_nr) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L478"
        ((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__(0, (@:checkr _d ?? throw "null pointer dereference")._nbuf) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _d ?? throw "null pointer dereference")._buf.__slice__(_nr) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L479"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _d ?? throw "null pointer dereference")._err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
