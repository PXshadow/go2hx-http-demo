package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
function _http2parseUintBytes(_s:go.Slice<go.GoUInt8>, _base:go.GoInt, _bitSize:go.GoInt):{ var _0 : go.GoUInt64; var _1 : go.Error; } {
        var _n = (0 : go.GoUInt64), _err = (null : go.Error);
        var _v_57:go.GoUInt8 = (0 : go.GoUInt8);
        var _i_56:go.GoInt = (0 : go.GoInt);
        var _s0_55:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _maxVal_54:go.GoUInt64 = (0 : go.GoUInt64);
        var _cutoff_53:go.GoUInt64 = (0 : go.GoUInt64);
        var _n1_59:go.GoUInt64 = (0 : go.GoUInt64);
        var _d_58:go.GoUInt8 = (0 : go.GoUInt8);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3157"
                    if (_bitSize == ((0 : go.GoInt))) {
                        _gotoNext = 7617119i64;
                    } else {
                        _gotoNext = 7617159i64;
                    };
                } else if (__value__ == (7617119i64)) {
                    _bitSize = (32 : go.GoInt);
                    _gotoNext = 7617159i64;
                } else if (__value__ == (7617159i64)) {
                    _s0_55 = _s;
                    _gotoNext = 7617168i64;
                } else if (__value__ == (7617168i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3162"
                    if (((_s.length) < (1 : go.GoInt) : Bool)) {
                        _gotoNext = 7617178i64;
                    } else if ((((2 : go.GoInt) <= _base : Bool) && (_base <= (36 : go.GoInt) : Bool) : Bool)) {
                        _gotoNext = 7617236i64;
                    } else if (_base == ((0 : go.GoInt))) {
                        _gotoNext = 7617299i64;
                    } else {
                        _gotoNext = 7617580i64;
                    };
                } else if (__value__ == (7617178i64)) {
                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7617236i64)) {
                    _gotoNext = 7617664i64;
                } else if (__value__ == (7617299i64)) {
                    _gotoNext = 7617350i64;
                } else if (__value__ == (7617350i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3172"
                    if (((_s[(0 : go.GoInt)] == ((48 : go.GoUInt8)) && ((_s.length) > (1 : go.GoInt) : Bool) : Bool) && (((_s[(1 : go.GoInt)] == (120 : go.GoUInt8)) || (_s[(1 : go.GoInt)] == (88 : go.GoUInt8)) : Bool)) : Bool)) {
                        _gotoNext = 7617361i64;
                    } else if (_s[(0 : go.GoInt)] == ((48 : go.GoUInt8))) {
                        _gotoNext = 7617520i64;
                    } else {
                        _gotoNext = 7617552i64;
                    };
                } else if (__value__ == (7617361i64)) {
                    _base = (16 : go.GoInt);
                    _s = (_s.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3176"
                    if (((_s.length) < (1 : go.GoInt) : Bool)) {
                        _gotoNext = 7617468i64;
                    } else {
                        _gotoNext = 7617664i64;
                    };
                } else if (__value__ == (7617468i64)) {
                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7617520i64)) {
                    _base = (8 : go.GoInt);
                    _gotoNext = 7617664i64;
                } else if (__value__ == (7617552i64)) {
                    _base = (10 : go.GoInt);
                    _gotoNext = 7617664i64;
                } else if (__value__ == (7617580i64)) {
                    _err = go._internal.errors.Errors_new_.new_((("invalid base " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_base)?.__copy__() : go.GoString)?.__copy__());
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7617664i64)) {
                    _n = (0i64 : go.GoUInt64);
                    _cutoff_53 = go._internal.net.http.Http__http2cutoff64._http2cutoff64(_base);
                    _maxVal_54 = (((1i64 : go.GoUInt64) << (_bitSize : go.GoUInt) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
                    _gotoNext = 7617732i64;
                } else if (__value__ == (7617732i64)) {
                    _i_56 = (0 : go.GoInt);
                    _gotoNext = 7617733i64;
                } else if (__value__ == (7617733i64)) {
                    //"file:///#L0"
                    if ((_i_56 < (_s.length) : Bool)) {
                        _gotoNext = 7617761i64;
                    } else {
                        _gotoNext = 7618353i64;
                    };
                } else if (__value__ == (7617761i64)) {
                    _d_58 = _s[(_i_56 : go.GoInt)];
                    _gotoNext = 7617790i64;
                } else if (__value__ == (7617790i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3198"
                    if ((((48 : go.GoUInt8) <= _d_58 : Bool) && (_d_58 <= (57 : go.GoUInt8) : Bool) : Bool)) {
                        _gotoNext = 7617801i64;
                    } else if ((((97 : go.GoUInt8) <= _d_58 : Bool) && (_d_58 <= (122 : go.GoUInt8) : Bool) : Bool)) {
                        _gotoNext = 7617845i64;
                    } else if ((((65 : go.GoUInt8) <= _d_58 : Bool) && (_d_58 <= (90 : go.GoUInt8) : Bool) : Bool)) {
                        _gotoNext = 7617894i64;
                    } else {
                        _gotoNext = 7617943i64;
                    };
                } else if (__value__ == (7617801i64)) {
                    _v_57 = (_d_58 - (48 : go.GoUInt8) : go.GoUInt8);
                    _gotoNext = 7618008i64;
                } else if (__value__ == (7617845i64)) {
                    _v_57 = ((_d_58 - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
                    _gotoNext = 7618008i64;
                } else if (__value__ == (7617894i64)) {
                    _v_57 = ((_d_58 - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8);
                    _gotoNext = 7618008i64;
                } else if (__value__ == (7617943i64)) {
                    _n = (0i64 : go.GoUInt64);
                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7618008i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3210"
                    if (((_v_57 : go.GoInt) >= _base : Bool)) {
                        _gotoNext = 7618026i64;
                    } else {
                        _gotoNext = 7618085i64;
                    };
                } else if (__value__ == (7618026i64)) {
                    _n = (0i64 : go.GoUInt64);
                    _err = go._internal.strconv.Strconv_errsyntax.errSyntax;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7618085i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3216"
                    if ((_n >= _cutoff_53 : Bool)) {
                        _gotoNext = 7618100i64;
                    } else {
                        _gotoNext = 7618188i64;
                    };
                } else if (__value__ == (7618100i64)) {
                    _n = (-1i64 : go.GoUInt64);
                    _err = go._internal.strconv.Strconv_errrange.errRange;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7618188i64)) {
                    _n = (_n * ((_base : go.GoUInt64)) : go.GoUInt64);
                    _n1_59 = (_n + (_v_57 : go.GoUInt64) : go.GoUInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3225"
                    if (((_n1_59 < _n : Bool) || (_n1_59 > _maxVal_54 : Bool) : Bool)) {
                        _gotoNext = 7618256i64;
                    } else {
                        _gotoNext = 7618341i64;
                    };
                } else if (__value__ == (7618256i64)) {
                    _n = (-1i64 : go.GoUInt64);
                    _err = go._internal.strconv.Strconv_errrange.errRange;
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7618341i64)) {
                    _n = _n1_59;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3195"
                    _i_56++;
                    _gotoNext = 7617733i64;
                } else if (__value__ == (7618353i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3234"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = 7618368i64;
                } else if (__value__ == (7618368i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3237"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.Error; } = { _0 : _n, _1 : go.Go.asInterface((go.Go.setRef(({ func : ("ParseUint" : go.GoString), num : (_s0_55 : go.GoString)?.__copy__(), err : _err } : go._internal.strconv.Strconv_numerror.NumError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
