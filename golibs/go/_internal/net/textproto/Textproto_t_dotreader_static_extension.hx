package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.T_dotReader_asInterface) class T_dotReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _d:go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {};
        var _br = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._r ?? throw "null pointer dereference").r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L333"
        while (((_n < (_b.length) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._state != (5 : go.GoInt)) : Bool)) {
            var _c:go.GoUInt8 = (0 : go.GoUInt8);
            {
                var __tmp__ = _br.readByte();
                _c = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L336"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L337"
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
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L340"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L342"
            {
                var __continue__ = false;
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = (@:checkr _d ?? throw "null pointer dereference")._state;
                        if (__value__ == ((0 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L344"
                            if (_c == ((46 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (1 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L346"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L348"
                            if (_c == ((13 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (3 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L350"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            (@:checkr _d ?? throw "null pointer dereference")._state = (4 : go.GoInt);
                            break;
                        } else if (__value__ == ((1 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L355"
                            if (_c == ((13 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (2 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L357"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L359"
                            if (_c == ((10 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (5 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L361"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            (@:checkr _d ?? throw "null pointer dereference")._state = (4 : go.GoInt);
                            break;
                        } else if (__value__ == ((2 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L366"
                            if (_c == ((10 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (5 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L368"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L372"
                            _br.unreadByte();
                            _c = (13 : go.GoUInt8);
                            (@:checkr _d ?? throw "null pointer dereference")._state = (4 : go.GoInt);
                            break;
                        } else if (__value__ == ((3 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L377"
                            if (_c == ((10 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (0 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L379"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L382"
                            _br.unreadByte();
                            _c = (13 : go.GoUInt8);
                            (@:checkr _d ?? throw "null pointer dereference")._state = (4 : go.GoInt);
                            break;
                        } else if (__value__ == ((4 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L387"
                            if (_c == ((13 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (3 : go.GoInt);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L389"
                                {
                                    __continue__ = true;
                                    break;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L391"
                            if (_c == ((10 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (0 : go.GoInt);
                            };
                            break;
                        };
                    };
                    break;
                };
                if (__continue__) continue;
            };
            _b[(_n : go.GoInt)] = _c;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L396"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L398"
        if (((_err == null) && ((@:checkr _d ?? throw "null pointer dereference")._state == (5 : go.GoInt)) : Bool)) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L401"
        if (((_err != null) && ((@:checkr (@:checkr _d ?? throw "null pointer dereference")._r ?? throw "null pointer dereference")._dot == _d) : Bool)) {
            (@:checkr (@:checkr _d ?? throw "null pointer dereference")._r ?? throw "null pointer dereference")._dot = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L404"
        return { _0 : _n, _1 : _err };
    }
}
