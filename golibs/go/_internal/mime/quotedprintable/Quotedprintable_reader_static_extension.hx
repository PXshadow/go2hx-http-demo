package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
@:keep @:allow(go._internal.mime.quotedprintable.Quotedprintable.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_reader.Reader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_reader.Reader> = _r;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L82"
        while (((_p.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L83"
            if (((@:checkr _r ?? throw "null pointer dereference")._line.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L84"
                if ((@:checkr _r ?? throw "null pointer dereference")._rerr != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L85"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _r ?? throw "null pointer dereference")._rerr };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                {
                    var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._br.readSlice((10 : go.GoUInt8));
                    (@:checkr _r ?? throw "null pointer dereference")._line = @:tmpset0 __tmp__._0;
                    (@:checkr _r ?? throw "null pointer dereference")._rerr = @:tmpset0 __tmp__._1;
                };
                var _hasLF = (go._internal.bytes.Bytes_hassuffix.hasSuffix((@:checkr _r ?? throw "null pointer dereference")._line, go._internal.mime.quotedprintable.Quotedprintable__lf._lf) : Bool);
                var _hasCR = (go._internal.bytes.Bytes_hassuffix.hasSuffix((@:checkr _r ?? throw "null pointer dereference")._line, go._internal.mime.quotedprintable.Quotedprintable__crlf._crlf) : Bool);
                var _wholeLine = (@:checkr _r ?? throw "null pointer dereference")._line;
                (@:checkr _r ?? throw "null pointer dereference")._line = go._internal.bytes.Bytes_trimrightfunc.trimRightFunc(_wholeLine, go._internal.mime.quotedprintable.Quotedprintable__isqpdiscardwhitespace._isQPDiscardWhitespace);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L94"
                if (go._internal.bytes.Bytes_hassuffix.hasSuffix((@:checkr _r ?? throw "null pointer dereference")._line, go._internal.mime.quotedprintable.Quotedprintable__softsuffix._softSuffix)) {
                    var _rightStripped = (_wholeLine.__slice__(((@:checkr _r ?? throw "null pointer dereference")._line.length)) : go.Slice<go.GoUInt8>);
                    (@:checkr _r ?? throw "null pointer dereference")._line = ((@:checkr _r ?? throw "null pointer dereference")._line.__slice__(0, (((@:checkr _r ?? throw "null pointer dereference")._line.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L97"
                    if (((!go._internal.bytes.Bytes_hasprefix.hasPrefix(_rightStripped, go._internal.mime.quotedprintable.Quotedprintable__lf._lf) && !go._internal.bytes.Bytes_hasprefix.hasPrefix(_rightStripped, go._internal.mime.quotedprintable.Quotedprintable__crlf._crlf) : Bool) && !((((_rightStripped.length) == ((0 : go.GoInt)) && (((@:checkr _r ?? throw "null pointer dereference")._line.length) > (0 : go.GoInt) : Bool) : Bool) && (({
                        final __t__ = (@:checkr _r ?? throw "null pointer dereference")._rerr;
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
                    })) : Bool)) : Bool)) {
                        (@:checkr _r ?? throw "null pointer dereference")._rerr = go._internal.fmt.Fmt_errorf.errorf(("quotedprintable: invalid bytes after =: %q" : go.GoString), new go.AnyInterface(_rightStripped, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                    };
                } else if (_hasLF) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L102"
                    if (_hasCR) {
                        (@:checkr _r ?? throw "null pointer dereference")._line = ((@:checkr _r ?? throw "null pointer dereference")._line.__append__((13 : go.GoUInt8), (10 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    } else {
                        (@:checkr _r ?? throw "null pointer dereference")._line = ((@:checkr _r ?? throw "null pointer dereference")._line.__append__((10 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L108"
                continue;
            };
            var _b = ((@:checkr _r ?? throw "null pointer dereference")._line[(0 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L112"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    if (_b == ((61 : go.GoUInt8))) {
                        {
                            var __tmp__ = go._internal.mime.quotedprintable.Quotedprintable__readhexbyte._readHexByte(((@:checkr _r ?? throw "null pointer dereference")._line.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>));
                            _b = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L115"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L116"
                            if ((((((@:checkr _r ?? throw "null pointer dereference")._line.length) >= (2 : go.GoInt) : Bool) && (@:checkr _r ?? throw "null pointer dereference")._line[(1 : go.GoInt)] != ((13 : go.GoUInt8)) : Bool) && ((@:checkr _r ?? throw "null pointer dereference")._line[(1 : go.GoInt)] != (10 : go.GoUInt8)) : Bool)) {
                                _b = (61 : go.GoUInt8);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L119"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L121"
                            return {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                                _n = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                        };
                        (@:checkr _r ?? throw "null pointer dereference")._line = ((@:checkr _r ?? throw "null pointer dereference")._line.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
                        break;
                    } else if (((_b == ((9 : go.GoUInt8)) || _b == ((13 : go.GoUInt8)) : Bool) || (_b == (10 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L125"
                        break;
                        break;
                    } else if ((_b >= (128 : go.GoUInt8) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L129"
                        break;
                        break;
                    } else if (((_b < (32 : go.GoUInt8) : Bool) || (_b > (126 : go.GoUInt8) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L131"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : go._internal.fmt.Fmt_errorf.errorf(("quotedprintable: invalid unescaped byte 0x%02x in body" : go.GoString), new go.AnyInterface(_b, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind)))) };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        break;
                    };
                    break;
                };
            };
            _p[(0 : go.GoInt)] = _b;
            _p = (_p.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            (@:checkr _r ?? throw "null pointer dereference")._line = ((@:checkr _r ?? throw "null pointer dereference")._line.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L136"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L138"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
