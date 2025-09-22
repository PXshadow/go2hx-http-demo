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
@:keep @:allow(go._internal.mime.multipart.Multipart.T_sectionReadCloser_asInterface) class T_sectionReadCloser_static_extension {
    @:keep
    @:tdfield
    static public function close( _rc:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser):go.Error {
        @:recv var _rc:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser = _rc?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L302"
        if (_rc.closer != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L303"
            return _rc.closer.close();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L305"
        return (null : go.Error);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function size( __self__:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser):go.GoInt64 return @:_5 __self__.size();
    @:embedded
    @:embeddededffieldsffun
    public static function seek( __self__:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser, _0:go.GoInt64, _1:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_5 __self__.seek(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function readAt( __self__:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser, _0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.readAt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
}
