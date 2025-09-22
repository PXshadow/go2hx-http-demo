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
@:keep @:allow(go._internal.mime.multipart.Multipart.FileHeader_asInterface) class FileHeader_static_extension {
    @:keep
    @:tdfield
    static public function open( _fh:go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>):{ var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Error; } {
        @:recv var _fh:go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader> = _fh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L269"
        {
            var _b = (@:checkr _fh ?? throw "null pointer dereference")._content;
            if (_b != null) {
                var _r = go._internal.io.Io_newsectionreader.newSectionReader(go.Go.asInterface(go._internal.bytes.Bytes_newreader.newReader(_b), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader })), (0i64 : go.GoInt64), (_b.length : go.GoInt64));
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L271"
                return { _0 : go.Go.asInterface((new go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser(_r, (null : go._internal.io.Io_closer.Closer)) : go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser), _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_sectionreadcloserdott_sectionreadcloser.__type__godot_internaldotmimedotmultipartdotMultipart_t_sectionreadcloserdotT_sectionReadCloser), _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L273"
        if ((@:checkr _fh ?? throw "null pointer dereference")._tmpshared) {
            var __tmp__ = go._internal.os.Os_open.open((@:checkr _fh ?? throw "null pointer dereference")._tmpfile?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L275"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L276"
                return { _0 : (null : go._internal.mime.multipart.Multipart_file.File), _1 : _err };
            };
            var _r = go._internal.io.Io_newsectionreader.newSectionReader(go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), (@:checkr _fh ?? throw "null pointer dereference")._tmpoff, (@:checkr _fh ?? throw "null pointer dereference").size);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L279"
            return { _0 : go.Go.asInterface((new go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser(_r, go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }))) : go._internal.mime.multipart.Multipart_t_sectionreadcloser.T_sectionReadCloser), _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_sectionreadcloserdott_sectionreadcloser.__type__godot_internaldotmimedotmultipartdotMultipart_t_sectionreadcloserdotT_sectionReadCloser), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L281"
        return ({
            @:explicitConversion final __tmp__ = go._internal.os.Os_open.open((@:checkr _fh ?? throw "null pointer dereference")._tmpfile?.__copy__());
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), _1 : __tmp__._1 };
        });
    }
}
