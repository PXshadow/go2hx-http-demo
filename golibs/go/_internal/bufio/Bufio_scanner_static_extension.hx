package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:keep @:allow(go._internal.bufio.Bufio.Scanner_asInterface) class Scanner_static_extension {
    @:keep
    @:tdfield
    static public function split( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>, _split:go._internal.bufio.Bufio_splitfunc.SplitFunc):Void {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L280"
        if ((@:checkr _s ?? throw "null pointer dereference")._scanCalled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L281"
            throw new go.AnyInterface(("Split called after Scan" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _s ?? throw "null pointer dereference")._split = _split;
    }
    @:keep
    @:tdfield
    static public function buffer( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>, _buf:go.Slice<go.GoUInt8>, _max:go.GoInt):Void {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L268"
        if ((@:checkr _s ?? throw "null pointer dereference")._scanCalled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L269"
            throw new go.AnyInterface(("Buffer called after Scan" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _s ?? throw "null pointer dereference")._buf = (_buf.__slice__((0 : go.GoInt), _buf.capacity) : go.Slice<go.GoUInt8>);
        (@:checkr _s ?? throw "null pointer dereference")._maxTokenSize = _max;
    }
    @:keep
    @:tdfield
    static public function _setErr( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>, _err:go.Error):Void {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L253"
        if ((((@:checkr _s ?? throw "null pointer dereference")._err == null) || (({
            final __t__ = (@:checkr _s ?? throw "null pointer dereference")._err;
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
        })) : Bool)) {
            (@:checkr _s ?? throw "null pointer dereference")._err = _err;
        };
    }
    @:keep
    @:tdfield
    static public function _advance( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>, _n:go.GoInt):Bool {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L239"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L240"
            _s._setErr(go._internal.bufio.Bufio_errnegativeadvance.errNegativeAdvance);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L241"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L243"
        if ((_n > ((@:checkr _s ?? throw "null pointer dereference")._end - (@:checkr _s ?? throw "null pointer dereference")._start : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L244"
            _s._setErr(go._internal.bufio.Bufio_erradvancetoofar.errAdvanceTooFar);
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L245"
            return false;
        };
        (@:checkr _s ?? throw "null pointer dereference")._start = ((@:checkr _s ?? throw "null pointer dereference")._start + (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L248"
        return true;
    }
    @:keep
    @:tdfield
    static public function scan( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>):Bool {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L136"
        if ((@:checkr _s ?? throw "null pointer dereference")._done) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L137"
            return false;
        };
        (@:checkr _s ?? throw "null pointer dereference")._scanCalled = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L141"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L145"
            if ((((@:checkr _s ?? throw "null pointer dereference")._end > (@:checkr _s ?? throw "null pointer dereference")._start : Bool) || ((@:checkr _s ?? throw "null pointer dereference")._err != null) : Bool)) {
                var __tmp__ = (@:checkr _s ?? throw "null pointer dereference")._split(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__((@:checkr _s ?? throw "null pointer dereference")._start, (@:checkr _s ?? throw "null pointer dereference")._end) : go.Slice<go.GoUInt8>), (@:checkr _s ?? throw "null pointer dereference")._err != null), _advance:go.GoInt = __tmp__._0, _token:go.Slice<go.GoUInt8> = __tmp__._1, _err:go.Error = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L147"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L148"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.bufio.Bufio_errfinaltoken.errFinalToken;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        (@:checkr _s ?? throw "null pointer dereference")._token = _token;
                        (@:checkr _s ?? throw "null pointer dereference")._done = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L151"
                        return true;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L153"
                    _s._setErr(_err);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L154"
                    return false;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L156"
                if (!_s._advance(_advance)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L157"
                    return false;
                };
                (@:checkr _s ?? throw "null pointer dereference")._token = _token;
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L160"
                if (_token != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L161"
                    if ((((@:checkr _s ?? throw "null pointer dereference")._err == null) || (_advance > (0 : go.GoInt) : Bool) : Bool)) {
                        (@:checkr _s ?? throw "null pointer dereference")._empties = (0 : go.GoInt);
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L165"
                        (@:checkr _s ?? throw "null pointer dereference")._empties++;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L166"
                        if (((@:checkr _s ?? throw "null pointer dereference")._empties > (100 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L167"
                            throw new go.AnyInterface(("bufio.Scan: too many empty tokens without progressing" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L170"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L175"
            if ((@:checkr _s ?? throw "null pointer dereference")._err != null) {
                (@:checkr _s ?? throw "null pointer dereference")._start = (0 : go.GoInt);
                (@:checkr _s ?? throw "null pointer dereference")._end = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L179"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L184"
            if ((((@:checkr _s ?? throw "null pointer dereference")._start > (0 : go.GoInt) : Bool) && ((((@:checkr _s ?? throw "null pointer dereference")._end == ((@:checkr _s ?? throw "null pointer dereference")._buf.length)) || ((@:checkr _s ?? throw "null pointer dereference")._start > (((@:checkr _s ?? throw "null pointer dereference")._buf.length) / (2 : go.GoInt) : go.GoInt) : Bool) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L185"
                (@:checkr _s ?? throw "null pointer dereference")._buf.__copyTo__(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__((@:checkr _s ?? throw "null pointer dereference")._start, (@:checkr _s ?? throw "null pointer dereference")._end) : go.Slice<go.GoUInt8>));
                (@:checkr _s ?? throw "null pointer dereference")._end = ((@:checkr _s ?? throw "null pointer dereference")._end - ((@:checkr _s ?? throw "null pointer dereference")._start) : go.GoInt);
                (@:checkr _s ?? throw "null pointer dereference")._start = (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L190"
            if ((@:checkr _s ?? throw "null pointer dereference")._end == (((@:checkr _s ?? throw "null pointer dereference")._buf.length))) {
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L193"
                if (((((@:checkr _s ?? throw "null pointer dereference")._buf.length) >= (@:checkr _s ?? throw "null pointer dereference")._maxTokenSize : Bool) || (((@:checkr _s ?? throw "null pointer dereference")._buf.length) > (1073741823 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L194"
                    _s._setErr(go._internal.bufio.Bufio_errtoolong.errTooLong);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L195"
                    return false;
                };
                var _newSize = (((@:checkr _s ?? throw "null pointer dereference")._buf.length) * (2 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L198"
                if (_newSize == ((0 : go.GoInt))) {
                    _newSize = (4096 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L201"
                if ((_newSize > (@:checkr _s ?? throw "null pointer dereference")._maxTokenSize : Bool)) {
                    _newSize = (@:checkr _s ?? throw "null pointer dereference")._maxTokenSize;
                };
                var _newBuf = (new go.Slice<go.GoUInt8>((_newSize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L205"
                _newBuf.__copyTo__(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__((@:checkr _s ?? throw "null pointer dereference")._start, (@:checkr _s ?? throw "null pointer dereference")._end) : go.Slice<go.GoUInt8>));
                (@:checkr _s ?? throw "null pointer dereference")._buf = _newBuf;
                (@:checkr _s ?? throw "null pointer dereference")._end = ((@:checkr _s ?? throw "null pointer dereference")._end - ((@:checkr _s ?? throw "null pointer dereference")._start) : go.GoInt);
                (@:checkr _s ?? throw "null pointer dereference")._start = (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L213"
            {
                var _loop = (0 : go.GoInt);
                while (true) {
                    var __tmp__ = (@:checkr _s ?? throw "null pointer dereference")._r.read(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__((@:checkr _s ?? throw "null pointer dereference")._end, ((@:checkr _s ?? throw "null pointer dereference")._buf.length)) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L215"
                    if (((_n < (0 : go.GoInt) : Bool) || ((((@:checkr _s ?? throw "null pointer dereference")._buf.length) - (@:checkr _s ?? throw "null pointer dereference")._end : go.GoInt) < _n : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L216"
                        _s._setErr(go._internal.bufio.Bufio_errbadreadcount.errBadReadCount);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L217"
                        break;
                    };
                    (@:checkr _s ?? throw "null pointer dereference")._end = ((@:checkr _s ?? throw "null pointer dereference")._end + (_n) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L220"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L221"
                        _s._setErr(_err);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L222"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L224"
                    if ((_n > (0 : go.GoInt) : Bool)) {
                        (@:checkr _s ?? throw "null pointer dereference")._empties = (0 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L226"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L228"
                    _loop++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L229"
                    if ((_loop > (100 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L230"
                        _s._setErr(go._internal.io.Io_errnoprogress.errNoProgress);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L231"
                        break;
                    };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function text( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>):go.GoString {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L113"
        return ((@:checkr _s ?? throw "null pointer dereference")._token : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function bytes( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>):go.Slice<go.GoUInt8> {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L107"
        return (@:checkr _s ?? throw "null pointer dereference")._token;
    }
    @:keep
    @:tdfield
    static public function err( _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner>):go.Error {
        @:recv var _s:go.Ref<go._internal.bufio.Bufio_scanner.Scanner> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L97"
        if (({
            final __t__ = (@:checkr _s ?? throw "null pointer dereference")._err;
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L98"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L100"
        return (@:checkr _s ?? throw "null pointer dereference")._err;
    }
}
