package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.T_input_asInterface) class T_input_static_extension {
    @:keep
    @:tdfield
    static public function _hangul( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt):go.GoInt32 {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        var _r = (0 : go.GoInt32);
        var _size:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L94"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L95"
            if (!_internal.golangdotorg.x.text.unicode.norm.Norm__ishangulstring._isHangulString(((@:checkr _in ?? throw "null pointer dereference")._str.__slice__(_p) : go.GoString)?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L96"
                return _r = (0 : go.GoInt32);
            };
            {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(((@:checkr _in ?? throw "null pointer dereference")._str.__slice__(_p) : go.GoString)?.__copy__());
                _r = @:tmpset0 __tmp__._0;
                _size = @:tmpset0 __tmp__._1;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L100"
            if (!_internal.golangdotorg.x.text.unicode.norm.Norm__ishangul._isHangul(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_p) : go.Slice<go.GoUInt8>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L101"
                return _r = (0 : go.GoInt32);
            };
            {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_p) : go.Slice<go.GoUInt8>));
                _r = @:tmpset0 __tmp__._0;
                _size = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L105"
        if (_size != ((3 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L106"
            return _r = (0 : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L108"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _charinfoNFKC( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L86"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L87"
            return _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookupString(((@:checkr _in ?? throw "null pointer dereference")._str.__slice__(_p) : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L89"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__nfkcdata._nfkcData._lookup(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_p) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _charinfoNFC( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L79"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L80"
            return _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookupString(((@:checkr _in ?? throw "null pointer dereference")._str.__slice__(_p) : go.GoString)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L82"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__nfcdata._nfcData._lookup(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_p) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _copySlice( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _buf:go.Slice<go.GoUInt8>, _b:go.GoInt, _e:go.GoInt):go.GoInt {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L72"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L73"
            return _buf.__copyTo__(((@:checkr _in ?? throw "null pointer dereference")._str.__slice__(_b, _e) : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L75"
        return _buf.__copyTo__(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_b, _e) : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _appendSlice( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _buf:go.Slice<go.GoUInt8>, _b:go.GoInt, _e:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L62"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L63"
            return (_buf.__append__(...(((@:checkr _in ?? throw "null pointer dereference")._bytes.__slice__(_b, _e) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L65"
        {
            var _i = (_b : go.GoInt);
            while ((_i < _e : Bool)) {
                _buf = (_buf.__append__((@:checkr _in ?? throw "null pointer dereference")._str[(_i : go.GoInt)]) : go.Slice<go.GoUInt8>);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L68"
        return _buf;
    }
    @:keep
    @:tdfield
    static public function _skipContinuationBytes( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt):go.GoInt {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L51"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L52"
            while (((_p < ((@:checkr _in ?? throw "null pointer dereference")._str.length) : Bool) && !go._internal.unicode.utf8.Utf8_runestart.runeStart((@:checkr _in ?? throw "null pointer dereference")._str[(_p : go.GoInt)]) : Bool)) {
                {};
                _p++;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L55"
            while (((_p < ((@:checkr _in ?? throw "null pointer dereference")._bytes.length) : Bool) && !go._internal.unicode.utf8.Utf8_runestart.runeStart((@:checkr _in ?? throw "null pointer dereference")._bytes[(_p : go.GoInt)]) : Bool)) {
                {};
                _p++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L58"
        return _p;
    }
    @:keep
    @:tdfield
    static public function _skipASCII( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt, _max:go.GoInt):go.GoInt {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L40"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L41"
            while (((_p < _max : Bool) && ((@:checkr _in ?? throw "null pointer dereference")._str[(_p : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool)) {
                {};
                _p++;
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L44"
            while (((_p < _max : Bool) && ((@:checkr _in ?? throw "null pointer dereference")._bytes[(_p : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool)) {
                {};
                _p++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L47"
        return _p;
    }
    @:keep
    @:tdfield
    static public function __byte( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _p:go.GoInt):go.GoUInt8 {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L33"
        if ((@:checkr _in ?? throw "null pointer dereference")._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L34"
            return (@:checkr _in ?? throw "null pointer dereference")._str[(_p : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/input.go#L36"
        return (@:checkr _in ?? throw "null pointer dereference")._bytes[(_p : go.GoInt)];
    }
    @:keep
    @:tdfield
    static public function _setString( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _str:go.GoString):Void {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        (@:checkr _in ?? throw "null pointer dereference")._str = _str?.__copy__();
        (@:checkr _in ?? throw "null pointer dereference")._bytes = (null : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _setBytes( _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input>, _str:go.Slice<go.GoUInt8>):Void {
        @:recv var _in:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input> = _in;
        (@:checkr _in ?? throw "null pointer dereference")._str = (go.Go.str() : go.GoString)?.__copy__();
        (@:checkr _in ?? throw "null pointer dereference")._bytes = _str;
    }
}
