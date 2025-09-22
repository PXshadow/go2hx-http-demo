package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:keep @:allow(_internal.golangdotorg.x.text.unicode.norm.Norm.Iter_asInterface) class Iter_static_extension {
    @:keep
    @:tdfield
    static public function next( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.Slice<go.GoUInt8> {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L125"
        return (@:checkr _i ?? throw "null pointer dereference")._next(_i);
    }
    @:keep
    @:tdfield
    static public function done( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):Bool {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L116"
        return ((@:checkr _i ?? throw "null pointer dereference")._p >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool);
    }
    @:keep
    @:tdfield
    static public function _setDone( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):Void {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        (@:checkr _i ?? throw "null pointer dereference")._next = _internal.golangdotorg.x.text.unicode.norm.Norm__nextdone._nextDone;
        (@:checkr _i ?? throw "null pointer dereference")._p = (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc;
    }
    @:keep
    @:tdfield
    static public function pos( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>):go.GoInt {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L106"
        return (@:checkr _i ?? throw "null pointer dereference")._p;
    }
    @:keep
    @:tdfield
    static public function _returnSlice( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>, _a:go.GoInt, _b:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L98"
        if ((@:checkr _i ?? throw "null pointer dereference")._rb._src._bytes == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L99"
            return ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0, ((@:checkr _i ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _i ?? throw "null pointer dereference")._rb._src._str.__slice__(_a, _b) : go.GoString))) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L101"
        return ((@:checkr _i ?? throw "null pointer dereference")._rb._src._bytes.__slice__(_a, _b) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function seek( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        var _abs:go.GoInt64 = (0 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L68"
        {
            final __value__ = _whence;
            if (__value__ == ((0 : go.GoInt))) {
                _abs = _offset;
            } else if (__value__ == ((1 : go.GoInt))) {
                _abs = (((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt64) + _offset : go.GoInt64);
            } else if (__value__ == ((2 : go.GoInt))) {
                _abs = (((@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : go.GoInt64) + _offset : go.GoInt64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L76"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.fmt.Fmt_errorf.errorf(("norm: invalid whence" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L78"
        if ((_abs < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L79"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.fmt.Fmt_errorf.errorf(("norm: negative position" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L81"
        if (((_abs : go.GoInt) >= (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L82"
            _i._setDone();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L83"
            return { _0 : ((@:checkr _i ?? throw "null pointer dereference")._p : go.GoInt64), _1 : (null : go.Error) };
        };
        (@:checkr _i ?? throw "null pointer dereference")._p = (_abs : go.GoInt);
        (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (null : go.Slice<go.GoUInt8>);
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L89"
        (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L90"
        return { _0 : _abs, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function initString( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>, _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.GoString):Void {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        (@:checkr _i ?? throw "null pointer dereference")._p = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L50"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L51"
            _i._setDone();
            (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L53"
            return;
        };
        (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L56"
        (@:checkr _i ?? throw "null pointer dereference")._rb._initString(_f, _src?.__copy__());
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        (@:checkr _i ?? throw "null pointer dereference")._asciiF = _internal.golangdotorg.x.text.unicode.norm.Norm__nextasciistring._nextASCIIString;
        (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L60"
        (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
    }
    @:keep
    @:tdfield
    static public function init( _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter>, _f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _i:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_iter.Iter> = _i;
        (@:checkr _i ?? throw "null pointer dereference")._p = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L34"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L35"
            _i._setDone();
            (@:checkr _i ?? throw "null pointer dereference")._rb._nsrc = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L37"
            return;
        };
        (@:checkr _i ?? throw "null pointer dereference")._multiSeg = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L40"
        (@:checkr _i ?? throw "null pointer dereference")._rb._init(_f, _src);
        (@:checkr _i ?? throw "null pointer dereference")._next = (@:checkr _i ?? throw "null pointer dereference")._rb._f._nextMain;
        (@:checkr _i ?? throw "null pointer dereference")._asciiF = _internal.golangdotorg.x.text.unicode.norm.Norm__nextasciibytes._nextASCIIBytes;
        (@:checkr _i ?? throw "null pointer dereference")._info = (@:checkr _i ?? throw "null pointer dereference")._rb._f._info((@:checkr _i ?? throw "null pointer dereference")._rb._src?.__copy__(), (@:checkr _i ?? throw "null pointer dereference")._p)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/iter.go#L44"
        (go.Go.pointer((@:checkr _i ?? throw "null pointer dereference")._rb._ss) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_streamsafepointer.T_streamSafePointer)._first((@:checkr _i ?? throw "null pointer dereference")._info?.__copy__());
    }
}
