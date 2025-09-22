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
class Header_asInterface {
    @:keep
    public dynamic function _writeSubset(_w:go._internal.io.Io_writer.Writer, _exclude:go.GoMap<go.GoString, Bool>, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error return @:_0 __self__.value._writeSubset(_w, _exclude, _trace);
    @:keep
    public dynamic function writeSubset(_w:go._internal.io.Io_writer.Writer, _exclude:go.GoMap<go.GoString, Bool>):go.Error return @:_0 __self__.value.writeSubset(_w, _exclude);
    @:keep
    public dynamic function _sortedKeyValues(_exclude:go.GoMap<go.GoString, Bool>):{ var _0 : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>; var _1 : go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>; } return @:_0 __self__.value._sortedKeyValues(_exclude);
    @:keep
    public dynamic function clone():go._internal.net.http.Http_header.Header return @:_0 __self__.value.clone();
    @:keep
    public dynamic function _write(_w:go._internal.io.Io_writer.Writer, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error return @:_0 __self__.value._write(_w, _trace);
    @:keep
    public dynamic function write(_w:go._internal.io.Io_writer.Writer):go.Error return @:_0 __self__.value.write(_w);
    @:keep
    public dynamic function del(_key:go.GoString):Void @:_0 __self__.value.del(_key);
    @:keep
    public dynamic function _has(_key:go.GoString):Bool return @:_0 __self__.value._has(_key);
    @:keep
    public dynamic function _get(_key:go.GoString):go.GoString return @:_0 __self__.value._get(_key);
    @:keep
    public dynamic function values(_key:go.GoString):go.Slice<go.GoString> return @:_0 __self__.value.values(_key);
    @:keep
    public dynamic function get(_key:go.GoString):go.GoString return @:_0 __self__.value.get(_key);
    @:keep
    public dynamic function set(_key:go.GoString, _value:go.GoString):Void @:_0 __self__.value.set(_key, _value);
    @:keep
    public dynamic function add(_key:go.GoString, _value:go.GoString):Void @:_0 __self__.value.add(_key, _value);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_headerpointer.HeaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
