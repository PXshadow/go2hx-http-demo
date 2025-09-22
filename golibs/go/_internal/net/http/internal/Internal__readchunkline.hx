package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function _readChunkLine(_b:go.Ref<go._internal.bufio.Bufio_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var __tmp__ = _b.readSlice((10 : go.GoUInt8)), _p:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L130"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L133"
            if (({
                final __t__ = _err;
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
                _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            } else if (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = go._internal.bufio.Bufio_errbufferfull.errBufferFull;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))) {
                _err = go._internal.net.http.internal.Internal_errlinetoolong.errLineTooLong;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L138"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L140"
        if (((_p.length) >= (4096 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L141"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.net.http.internal.Internal_errlinetoolong.errLineTooLong };
        };
        _p = go._internal.net.http.internal.Internal__trimtrailingwhitespace._trimTrailingWhitespace(_p);
        {
            var __tmp__ = go._internal.net.http.internal.Internal__removechunkextension._removeChunkExtension(_p);
            _p = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L145"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L146"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L148"
        return { _0 : _p, _1 : (null : go.Error) };
    }
