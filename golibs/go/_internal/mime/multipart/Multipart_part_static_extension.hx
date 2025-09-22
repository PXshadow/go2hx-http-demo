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
@:keep @:allow(go._internal.mime.multipart.Multipart.Part_asInterface) class Part_static_extension {
    @:keep
    @:tdfield
    static public function close( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>):go.Error {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L326"
        go._internal.io.Io_copy.copy(go._internal.io.Io_discard.discard, go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L327"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function read( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>, _d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L185"
        return (@:checkr _p ?? throw "null pointer dereference")._r.read(_d);
    }
    @:keep
    @:tdfield
    static public function _populateHeaders( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>, _maxMIMEHeaderSize:go.GoInt64, _maxMIMEHeaders:go.GoInt64):go.Error {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        var _r = go._internal.net.textproto.Textproto_newreader.newReader((@:checkr (@:checkr _p ?? throw "null pointer dereference")._mr ?? throw "null pointer dereference")._bufReader);
        var __tmp__ = go._internal.mime.multipart.Multipart__readmimeheader._readMIMEHeader(_r, _maxMIMEHeaderSize, _maxMIMEHeaders), _header:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L172"
        if (_err == null) {
            (@:checkr _p ?? throw "null pointer dereference").header = _header;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L176"
        if (((_err != null) && (_err.error() == ("message too large" : go.GoString)) : Bool)) {
            _err = go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L179"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _parseContentDisposition( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>):Void {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        var _v = ((@:checkr _p ?? throw "null pointer dereference").header.get(("Content-Disposition" : go.GoString))?.__copy__() : go.GoString);
        var _err:go.Error = (null : go.Error);
        {
            var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_v?.__copy__());
            (@:checkr _p ?? throw "null pointer dereference")._disposition = @:tmpset0 __tmp__._0?.__copy__();
            (@:checkr _p ?? throw "null pointer dereference")._dispositionParams = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L108"
        if (_err != null) {
            (@:checkr _p ?? throw "null pointer dereference")._dispositionParams = go._internal.mime.multipart.Multipart__emptyparams._emptyParams;
        };
    }
    @:keep
    @:tdfield
    static public function fileName( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>):go.GoString {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L92"
        if ((@:checkr _p ?? throw "null pointer dereference")._dispositionParams == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L93"
            _p._parseContentDisposition();
        };
        var _filename = (((@:checkr _p ?? throw "null pointer dereference")._dispositionParams[("filename" : go.GoString)] ?? ("" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L96"
        if (_filename == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L97"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L101"
        return go._internal.path.filepath.Filepath_base.base(_filename?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function formName( _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>):go.GoString {
        @:recv var _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L79"
        if ((@:checkr _p ?? throw "null pointer dereference")._dispositionParams == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L80"
            _p._parseContentDisposition();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L82"
        if ((@:checkr _p ?? throw "null pointer dereference")._disposition != (("form-data" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L83"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L85"
        return ((@:checkr _p ?? throw "null pointer dereference")._dispositionParams[("name" : go.GoString)] ?? ("" : go.GoString))?.__copy__();
    }
}
