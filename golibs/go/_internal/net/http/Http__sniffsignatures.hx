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
var _sniffSignatures : go.Slice<go._internal.net.http.Http_t_sniffsig.T_sniffSig> = (new go.Slice<go._internal.net.http.Http_t_sniffsig.T_sniffSig>(51, 51, ...[
go.Go.asInterface(((("<!DOCTYPE HTML" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<HTML" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<HEAD" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<SCRIPT" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<IFRAME" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<H1" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<DIV" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<FONT" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<TABLE" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<A" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<STYLE" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<TITLE" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<B" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<BODY" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<BR" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<P" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface(((("<!--" : go.GoString) : go.GoString) : go._internal.net.http.Http_t_htmlsig.T_htmlSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_htmlsigdott_htmlsig.__type__godot_internaldotnetdothttpdotHttp_t_htmlsigdotT_htmlSig),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 255, 255, 255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((("<?xml" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), _skipWS : true, _ct : ("text/xml; charset=utf-8" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("%PDF-" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("application/pdf" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("%!PS-Adobe-" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("application/postscript" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 0, 0) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str(254, 255, 0, 0) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("text/plain; charset=utf-16be" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 0, 0) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str(255, 254, 0, 0) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("text/plain; charset=utf-16le" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 255, 0) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("\ufeff", 0) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("text/plain; charset=utf-8" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(0, 0, 1, 0) : go.GoString) : go.Slice<go.GoUInt8>), ("image/x-icon" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(0, 0, 2, 0) : go.GoString) : go.Slice<go.GoUInt8>), ("image/x-icon" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("BM" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("image/bmp" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("GIF87a" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("image/gif" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("GIF89a" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("image/gif" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255,
255,
255,
255,
0,
0,
0,
0,
255,
255,
255,
255,
255,
255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("RIFF", 0, 0, 0, 0, "WEBPVP") : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("image/webp" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(137, "PNG\r\n", 26, "\n") : go.GoString) : go.Slice<go.GoUInt8>), ("image/png" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(255, 216, 255) : go.GoString) : go.Slice<go.GoUInt8>), ("image/jpeg" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255,
255,
255,
255,
0,
0,
0,
0,
255,
255,
255,
255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("FORM", 0, 0, 0, 0, "AIFF") : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("audio/aiff" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((("ID3" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("audio/mpeg" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 255, 255, 255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("OggS", 0) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("application/ogg" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255, 255, 255, 255, 255, 255, 255, 255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("MThd", 0, 0, 0, 6) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("audio/midi" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255,
255,
255,
255,
0,
0,
0,
0,
255,
255,
255,
255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("RIFF", 0, 0, 0, 0, "AVI ") : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("video/avi" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef(({ _mask : ((go.Go.str(255,
255,
255,
255,
0,
0,
0,
0,
255,
255,
255,
255) : go.GoString) : go.Slice<go.GoUInt8>), _pat : ((go.Go.str("RIFF", 0, 0, 0, 0, "WAVE") : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("audio/wave" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((new go._internal.net.http.Http_t_mp4sig.T_mp4Sig() : go._internal.net.http.Http_t_mp4sig.T_mp4Sig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_mp4sigdott_mp4sig.__type__godot_internaldotnetdothttpdotHttp_t_mp4sigdotT_mp4Sig),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(26, "Eߣ") : go.GoString) : go.Slice<go.GoUInt8>), ("video/webm" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef(({ _pat : ((go.Go.str(0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
"LP") : go.GoString) : go.Slice<go.GoUInt8>), _mask : ((go.Go.str(0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
0,
255,
255) : go.GoString) : go.Slice<go.GoUInt8>), _ct : ("application/vnd.ms-fontobject" : go.GoString) } : go._internal.net.http.Http_t_maskedsig.T_maskedSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })) : go.Ref<go._internal.net.http.Http_t_maskedsig.T_maskedSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maskedsigdott_maskedsig.__type__godot_internaldotnetdothttpdotHttp_t_maskedsigdotT_maskedSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(0, 1, 0, 0) : go.GoString) : go.Slice<go.GoUInt8>), ("font/ttf" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("OTTO" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("font/otf" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("ttcf" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("font/collection" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("wOFF" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("font/woff" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((("wOF2" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>), ("font/woff2" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(31, 139, "\x08") : go.GoString) : go.Slice<go.GoUInt8>), ("application/x-gzip" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str("PK", 3, 4) : go.GoString) : go.Slice<go.GoUInt8>), ("application/zip" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str("Rar!", 26, "\x07", 0) : go.GoString) : go.Slice<go.GoUInt8>), ("application/x-rar-compressed" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str("Rar!", 26, "\x07", 1, 0) : go.GoString) : go.Slice<go.GoUInt8>), ("application/x-rar-compressed" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_t_exactsig.T_exactSig(((go.Go.str(0, "asm") : go.GoString) : go.Slice<go.GoUInt8>), ("application/wasm" : go.GoString)) : go._internal.net.http.Http_t_exactsig.T_exactSig), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })) : go.Ref<go._internal.net.http.Http_t_exactsig.T_exactSig>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_exactsigdott_exactsig.__type__godot_internaldotnetdothttpdotHttp_t_exactsigdotT_exactSig })),
go.Go.asInterface((new go._internal.net.http.Http_t_textsig.T_textSig() : go._internal.net.http.Http_t_textsig.T_textSig), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_textsigdott_textsig.__type__godot_internaldotnetdothttpdotHttp_t_textsigdotT_textSig)]) : go.Slice<go._internal.net.http.Http_t_sniffsig.T_sniffSig>);
