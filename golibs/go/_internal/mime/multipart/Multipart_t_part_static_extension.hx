package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.mime.multipart.Multipart.T_part_asInterface) class T_part_static_extension {
    @:keep
    @:tdfield
    static public function write( _p:go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part>, _d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L193"
        if ((@:checkr _p ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L194"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("multipart: can\'t write to finished part" : go.GoString)) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = (@:checkr (@:checkr _p ?? throw "null pointer dereference")._mw ?? throw "null pointer dereference")._w.write(_d);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L197"
        if (_err != null) {
            (@:checkr _p ?? throw "null pointer dereference")._we = _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L200"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _close( _p:go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part>):go.Error {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part> = _p;
        (@:checkr _p ?? throw "null pointer dereference")._closed = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L189"
        return (@:checkr _p ?? throw "null pointer dereference")._we;
    }
}
