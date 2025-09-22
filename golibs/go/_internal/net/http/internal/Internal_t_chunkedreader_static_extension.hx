package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.net.http.internal.Internal.T_chunkedReader_asInterface) class T_chunkedReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader> = _cr;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L71"
        while ((@:checkr _cr ?? throw "null pointer dereference")._err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L72"
            if ((@:checkr _cr ?? throw "null pointer dereference")._checkEnd) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L73"
                if (((_n > (0 : go.GoInt) : Bool) && ((@:checkr _cr ?? throw "null pointer dereference")._r.buffered() < (2 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L77"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L79"
                {
                    {
                        var __tmp__ = go._internal.io.Io_readfull.readFull(go.Go.asInterface((@:checkr _cr ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })), ((@:checkr _cr ?? throw "null pointer dereference")._buf.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>));
                        (@:checkr _cr ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
                    };
                    if ((@:checkr _cr ?? throw "null pointer dereference")._err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L80"
                        if ((((@:checkr _cr ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>) : go.GoString) != (("\r\n" : go.GoString))) {
                            (@:checkr _cr ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("malformed chunked encoding" : go.GoString));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L82"
                            break;
                        };
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L85"
                        if (({
                            final __t__ = (@:checkr _cr ?? throw "null pointer dereference")._err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) == (({
                            final __t__ = go._internal.io.Io_eof.eOF;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }))) {
                            (@:checkr _cr ?? throw "null pointer dereference")._err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L88"
                        break;
                    };
                };
                (@:checkr _cr ?? throw "null pointer dereference")._checkEnd = false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L92"
            if ((@:checkr _cr ?? throw "null pointer dereference")._n == ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L93"
                if (((_n > (0 : go.GoInt) : Bool) && !_cr._chunkHeaderAvailable() : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L96"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L98"
                _cr._beginChunk();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L99"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L101"
            if ((_b.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L102"
                break;
            };
            var _rbuf = _b;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L105"
            if (((_rbuf.length : go.GoUInt64) > (@:checkr _cr ?? throw "null pointer dereference")._n : Bool)) {
                _rbuf = (_rbuf.__slice__(0, (@:checkr _cr ?? throw "null pointer dereference")._n) : go.Slice<go.GoUInt8>);
            };
            var _n0:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = (@:checkr _cr ?? throw "null pointer dereference")._r.read(_rbuf);
                _n0 = @:tmpset0 __tmp__._0;
                (@:checkr _cr ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_n0) : go.GoInt);
            _b = (_b.__slice__(_n0) : go.Slice<go.GoUInt8>);
            (@:checkr _cr ?? throw "null pointer dereference")._n = ((@:checkr _cr ?? throw "null pointer dereference")._n - ((_n0 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L115"
            if ((((@:checkr _cr ?? throw "null pointer dereference")._n == (0i64 : go.GoUInt64)) && ((@:checkr _cr ?? throw "null pointer dereference")._err == null) : Bool)) {
                (@:checkr _cr ?? throw "null pointer dereference")._checkEnd = true;
            } else if (({
                final __t__ = (@:checkr _cr ?? throw "null pointer dereference")._err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                (@:checkr _cr ?? throw "null pointer dereference")._err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L121"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _cr ?? throw "null pointer dereference")._err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _chunkHeaderAvailable( _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader>):Bool {
        @:recv var _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader> = _cr;
        var _n = ((@:checkr _cr ?? throw "null pointer dereference")._r.buffered() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L63"
        if ((_n > (0 : go.GoInt) : Bool)) {
            var __tmp__ = (@:checkr _cr ?? throw "null pointer dereference")._r.peek(_n), _peek:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L65"
            return (go._internal.bytes.Bytes_indexbyte.indexByte(_peek, (10 : go.GoUInt8)) >= (0 : go.GoInt) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L67"
        return false;
    }
    @:keep
    @:tdfield
    static public function _beginChunk( _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader>):Void {
        @:recv var _cr:go.Ref<go._internal.net.http.internal.Internal_t_chunkedreader.T_chunkedReader> = _cr;
        var _line:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        {
            var __tmp__ = go._internal.net.http.internal.Internal__readchunkline._readChunkLine((@:checkr _cr ?? throw "null pointer dereference")._r);
            _line = @:tmpset0 __tmp__._0;
            (@:checkr _cr ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L49"
        if ((@:checkr _cr ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L50"
            return;
        };
        {
            var __tmp__ = go._internal.net.http.internal.Internal__parsehexuint._parseHexUint(_line);
            (@:checkr _cr ?? throw "null pointer dereference")._n = @:tmpset0 __tmp__._0;
            (@:checkr _cr ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L53"
        if ((@:checkr _cr ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L54"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L56"
        if ((@:checkr _cr ?? throw "null pointer dereference")._n == ((0i64 : go.GoUInt64))) {
            (@:checkr _cr ?? throw "null pointer dereference")._err = go._internal.io.Io_eof.eOF;
        };
    }
}
