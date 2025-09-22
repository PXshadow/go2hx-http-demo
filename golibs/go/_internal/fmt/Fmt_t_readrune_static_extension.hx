package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_readRune_asInterface) class T_readRune_static_extension {
    @:keep
    @:tdfield
    static public function unreadRune( _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune>):go.Error {
        @:recv var _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L370"
        if (((@:checkr _r ?? throw "null pointer dereference")._peekRune >= (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L371"
            return go._internal.errors.Errors_new_.new_(("fmt: scanning called UnreadRune with no rune available" : go.GoString));
        };
        (@:checkr _r ?? throw "null pointer dereference")._peekRune = (-1 ^ (@:checkr _r ?? throw "null pointer dereference")._peekRune);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L375"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readRune( _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune>):{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune> = _r;
        var _rr = (0 : go.GoInt32), _size = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L331"
        if (((@:checkr _r ?? throw "null pointer dereference")._peekRune >= (0 : go.GoInt32) : Bool)) {
            _rr = (@:checkr _r ?? throw "null pointer dereference")._peekRune;
            (@:checkr _r ?? throw "null pointer dereference")._peekRune = (-1 ^ (@:checkr _r ?? throw "null pointer dereference")._peekRune);
            _size = go._internal.unicode.utf8.Utf8_runelen.runeLen(_rr);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L335"
            return { _0 : _rr, _1 : _size, _2 : _err };
        };
        {
            var __tmp__ = _r._readByte();
            (@:checkr _r ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L338"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L339"
            return { _0 : _rr, _1 : _size, _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L341"
        if (((@:checkr _r ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool)) {
            _rr = ((@:checkr _r ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] : go.GoInt32);
            _size = (1 : go.GoInt);
            (@:checkr _r ?? throw "null pointer dereference")._peekRune = (-1 ^ _rr);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L346"
            return { _0 : _rr, _1 : _size, _2 : _err };
        };
        var _n:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L349"
        {
            _n = (1 : go.GoInt);
            while (!go._internal.unicode.utf8.Utf8_fullrune.fullRune(((@:checkr _r ?? throw "null pointer dereference")._buf.__slice__(0, _n) : go.Slice<go.GoUInt8>))) {
                {
                    var __tmp__ = _r._readByte();
                    (@:checkr _r ?? throw "null pointer dereference")._buf[(_n : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L351"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L352"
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
                        _err = (null : go.Error);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L354"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L356"
                    return { _0 : _rr, _1 : _size, _2 : _err };
                };
                _n++;
            };
        };
        {
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(((@:checkr _r ?? throw "null pointer dereference")._buf.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            _rr = @:tmpset0 __tmp__._0;
            _size = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L360"
        if ((_size < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L361"
            ((@:checkr _r ?? throw "null pointer dereference")._pendBuf.__slice__((@:checkr _r ?? throw "null pointer dereference")._pending) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._buf.__slice__(_size, _n) : go.Slice<go.GoUInt8>));
            (@:checkr _r ?? throw "null pointer dereference")._pending = ((@:checkr _r ?? throw "null pointer dereference")._pending + ((_n - _size : go.GoInt)) : go.GoInt);
        };
        (@:checkr _r ?? throw "null pointer dereference")._peekRune = (-1 ^ _rr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L366"
        return { _0 : _rr, _1 : _size, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _readByte( _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune>):{ var _0 : go.GoUInt8; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune> = _r;
        var _b = (0 : go.GoUInt8), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L315"
        if (((@:checkr _r ?? throw "null pointer dereference")._pending > (0 : go.GoInt) : Bool)) {
            _b = (@:checkr _r ?? throw "null pointer dereference")._pendBuf[(0 : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L317"
            ((@:checkr _r ?? throw "null pointer dereference")._pendBuf.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._pendBuf.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L318"
            (@:checkr _r ?? throw "null pointer dereference")._pending--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L319"
            return { _0 : _b, _1 : _err };
        };
        var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _r ?? throw "null pointer dereference")._reader, ((@:checkr _r ?? throw "null pointer dereference")._pendBuf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L322"
        if (_n != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L323"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : (0 : go.GoUInt8), _1 : _err };
                _b = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L325"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt8; var _1 : go.Error; } = { _0 : (@:checkr _r ?? throw "null pointer dereference")._pendBuf[(0 : go.GoInt)], _1 : _err };
            _b = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
