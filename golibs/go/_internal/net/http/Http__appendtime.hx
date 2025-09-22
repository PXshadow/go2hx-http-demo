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
function _appendTime(_b:go.Slice<go.GoUInt8>, _t:go._internal.time.Time_time.Time):go.Slice<go.GoUInt8> {
        {};
        {};
        _t = _t.uTC()?.__copy__();
        var __tmp__ = _t.date(), _yy:go.GoInt = __tmp__._0, _mm:go._internal.time.Time_month.Month = __tmp__._1, _dd:go.GoInt = __tmp__._2;
        var __tmp__ = _t.clock(), _hh:go.GoInt = __tmp__._0, _mn:go.GoInt = __tmp__._1, _ss:go.GoInt = __tmp__._2;
        var _day = ((("SunMonTueWedThuFriSat" : go.GoString).__slice__(((3 : go._internal.time.Time_weekday.Weekday) * _t.weekday() : go._internal.time.Time_weekday.Weekday)) : go.GoString)?.__copy__() : go.GoString);
        var _mon = ((("JanFebMarAprMayJunJulAugSepOctNovDec" : go.GoString).__slice__(((3 : go._internal.time.Time_month.Month) * ((_mm - (1 : go._internal.time.Time_month.Month) : go._internal.time.Time_month.Month)) : go._internal.time.Time_month.Month)) : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L956"
        return (_b.__append__(_day[(0 : go.GoInt)],
_day[(1 : go.GoInt)],
_day[(2 : go.GoInt)],
(44 : go.GoUInt8),
(32 : go.GoUInt8),
(((48 : go.GoInt) + (_dd / (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (_dd % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(32 : go.GoUInt8),
_mon[(0 : go.GoInt)],
_mon[(1 : go.GoInt)],
_mon[(2 : go.GoInt)],
(32 : go.GoUInt8),
(((48 : go.GoInt) + (_yy / (1000 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (((_yy / (100 : go.GoInt) : go.GoInt)) % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (((_yy / (10 : go.GoInt) : go.GoInt)) % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (_yy % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(32 : go.GoUInt8),
(((48 : go.GoInt) + (_hh / (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (_hh % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(58 : go.GoUInt8),
(((48 : go.GoInt) + (_mn / (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (_mn % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(58 : go.GoUInt8),
(((48 : go.GoInt) + (_ss / (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(((48 : go.GoInt) + (_ss % (10 : go.GoInt) : go.GoInt) : go.GoInt) : go.GoUInt8),
(32 : go.GoUInt8),
(71 : go.GoUInt8),
(77 : go.GoUInt8),
(84 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
