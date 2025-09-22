package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.T_dotWriter_asInterface) class T_dotWriter_static_extension {
    @:keep
    @:tdfield
    static public function close( _d:go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter>):go.Error {
        @:recv var _d:go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L104"
        if ((@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._dot == (_d)) {
            (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference")._dot = null;
        };
        var _bw = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference").w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L108"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = (@:checkr _d ?? throw "null pointer dereference")._state;
                    if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L113"
                        _bw.writeByte((10 : go.GoUInt8));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L114"
                        @:fallthrough {
                            __switchIndex__ = 2;
                            __run__ = true;
                            continue;
                        };
                        break;
                    } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (1 : go.GoInt)))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L116"
                        _bw.write(go._internal.net.textproto.Textproto__dotcrnl._dotcrnl);
                        break;
                        break;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L110"
                        _bw.writeByte((13 : go.GoUInt8));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L111"
                        @:fallthrough {
                            __switchIndex__ = 1;
                            __run__ = true;
                            continue;
                        };
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L118"
        return _bw.flush();
    }
    @:keep
    @:tdfield
    static public function write( _d:go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter> = _d;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _bw = (@:checkr (@:checkr _d ?? throw "null pointer dereference")._w ?? throw "null pointer dereference").w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L69"
        while ((_n < (_b.length) : Bool)) {
            var _c = (_b[(_n : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L71"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = (@:checkr _d ?? throw "null pointer dereference")._state;
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == ((0 : go.GoInt)) || __value__ == ((1 : go.GoInt))))) {
                            (@:checkr _d ?? throw "null pointer dereference")._state = (3 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L74"
                            if (_c == ((46 : go.GoUInt8))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L76"
                                _bw.writeByte((46 : go.GoUInt8));
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L78"
                            @:fallthrough {
                                __switchIndex__ = 1;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (__value__ == (3 : go.GoInt)))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L81"
                            if (_c == ((13 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (2 : go.GoInt);
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L84"
                            if (_c == ((10 : go.GoUInt8))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L85"
                                _bw.writeByte((13 : go.GoUInt8));
                                (@:checkr _d ?? throw "null pointer dereference")._state = (1 : go.GoInt);
                            };
                            break;
                            break;
                        } else if (__switchIndex__ == 2 || (__switchIndex__ == -1 && (__value__ == (2 : go.GoInt)))) {
                            (@:checkr _d ?? throw "null pointer dereference")._state = (3 : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L91"
                            if (_c == ((10 : go.GoUInt8))) {
                                (@:checkr _d ?? throw "null pointer dereference")._state = (1 : go.GoInt);
                            };
                            break;
                            break;
                        };
                    };
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L95"
            {
                _err = _bw.writeByte(_c);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L96"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L98"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L100"
        return { _0 : _n, _1 : _err };
    }
}
