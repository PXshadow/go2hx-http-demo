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
@:keep @:allow(go._internal.mime.multipart.Multipart.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L171"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._lastpart;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L172"
            {
                var _err = ((@:checkr _w ?? throw "null pointer dereference")._lastpart._close() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L173"
                    return _err;
                };
            };
            (@:checkr _w ?? throw "null pointer dereference")._lastpart = null;
        };
        var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf((@:checkr _w ?? throw "null pointer dereference")._w, ("\r\n--%s--\r\n" : go.GoString), new go.AnyInterface((@:checkr _w ?? throw "null pointer dereference")._boundary, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L178"
        return _err;
    }
    @:keep
    @:tdfield
    static public function writeField( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, _fieldname:go.GoString, _value:go.GoString):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        var __tmp__ = _w.createFormField(_fieldname?.__copy__()), _p:go._internal.io.Io_writer.Writer = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L161"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L162"
            return _err;
        };
        {
            var __tmp__ = _p.write((_value : go.Slice<go.GoUInt8>));
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L165"
        return _err;
    }
    @:keep
    @:tdfield
    static public function createFormField( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, _fieldname:go.GoString):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        var _h = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L153"
        _h.set(("Content-Disposition" : go.GoString), go._internal.fmt.Fmt_sprintf.sprintf(("form-data; name=\"%s\"" : go.GoString), new go.AnyInterface(go._internal.mime.multipart.Multipart__escapequotes._escapeQuotes(_fieldname?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L155"
        return _w.createPart(_h);
    }
    @:keep
    @:tdfield
    static public function createFormFile( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, _fieldname:go.GoString, _filename:go.GoString):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        var _h = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L142"
        _h.set(("Content-Disposition" : go.GoString), go._internal.fmt.Fmt_sprintf.sprintf(("form-data; name=\"%s\"; filename=\"%s\"" : go.GoString), new go.AnyInterface(go._internal.mime.multipart.Multipart__escapequotes._escapeQuotes(_fieldname?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.mime.multipart.Multipart__escapequotes._escapeQuotes(_filename?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L145"
        _h.set(("Content-Type" : go.GoString), ("application/octet-stream" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L146"
        return _w.createPart(_h);
    }
    @:keep
    @:tdfield
    static public function createPart( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, _header:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L98"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._lastpart;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L99"
            {
                var _err = ((@:checkr _w ?? throw "null pointer dereference")._lastpart._close() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L100"
                    return { _0 : (null : go._internal.io.Io_writer.Writer), _1 : _err };
                };
            };
        };
        var _b:go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L104"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._lastpart;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L105"
            go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), ("\r\n--%s\r\n" : go.GoString), new go.AnyInterface((@:checkr _w ?? throw "null pointer dereference")._boundary, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L107"
            go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), ("--%s\r\n" : go.GoString), new go.AnyInterface((@:checkr _w ?? throw "null pointer dereference")._boundary, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
        var _keys = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (_header.length)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L111"
        if (_header != null) for (_k => _ in _header) {
            _keys = (_keys.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L114"
        go._internal.sort.Sort_strings.strings(_keys);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L115"
        if (_keys != null) for (__0 => _k in _keys) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L116"
            if ((_header[_k] ?? (null : go.Slice<go.GoString>)) != null) for (__1 => _v in (_header[_k] ?? (null : go.Slice<go.GoString>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L117"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), ("%s: %s\r\n" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L120"
        go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), ("\r\n" : go.GoString));
        var __tmp__ = go._internal.io.Io_copy.copy((@:checkr _w ?? throw "null pointer dereference")._w, go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }))), __1:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L122"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L123"
            return { _0 : (null : go._internal.io.Io_writer.Writer), _1 : _err };
        };
        var _p = (go.Go.setRef(({ _mw : _w } : go._internal.mime.multipart.Multipart_t_part.T_part), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_partdott_part.__type__godot_internaldotmimedotmultipartdotMultipart_t_partdotT_part })) : go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part>);
        (@:checkr _w ?? throw "null pointer dereference")._lastpart = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L129"
        return { _0 : go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_partdott_part.__type__godot_internaldotmimedotmultipartdotMultipart_t_partdotT_part })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function formDataContentType( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>):go.GoString {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        var _b = ((@:checkr _w ?? throw "null pointer dereference")._boundary?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L78"
        if (go._internal.strings.Strings_containsany.containsAny(_b?.__copy__(), ("()<>@,;:\\\"/[]?= " : go.GoString))) {
            _b = ((("\"" : go.GoString) + _b?.__copy__() : go.GoString) + ("\"" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L81"
        return (("multipart/form-data; boundary=" : go.GoString) + _b?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function setBoundary( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, _boundary:go.GoString):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L46"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._lastpart;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L47"
            return go._internal.errors.Errors_new_.new_(("mime: SetBoundary called after write" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L50"
        if ((((_boundary.length) < (1 : go.GoInt) : Bool) || ((_boundary.length) > (70 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L51"
            return go._internal.errors.Errors_new_.new_(("mime: invalid boundary length" : go.GoString));
        };
        var _end = ((_boundary.length) - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L54"
        if (_boundary != null) for (_i => _b in _boundary) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L55"
            if ((((((65 : go.GoInt32) <= _b : Bool) && (_b <= (90 : go.GoInt32) : Bool) : Bool) || (((97 : go.GoInt32) <= _b : Bool) && (_b <= (122 : go.GoInt32) : Bool) : Bool) : Bool) || (((48 : go.GoInt32) <= _b : Bool) && (_b <= (57 : go.GoInt32) : Bool) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L56"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L58"
            {
                final __value__ = _b;
                if (__value__ == ((39 : go.GoInt32)) || __value__ == ((40 : go.GoInt32)) || __value__ == ((41 : go.GoInt32)) || __value__ == ((43 : go.GoInt32)) || __value__ == ((95 : go.GoInt32)) || __value__ == ((44 : go.GoInt32)) || __value__ == ((45 : go.GoInt32)) || __value__ == ((46 : go.GoInt32)) || __value__ == ((47 : go.GoInt32)) || __value__ == ((58 : go.GoInt32)) || __value__ == ((61 : go.GoInt32)) || __value__ == ((63 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L60"
                    continue;
                } else if (__value__ == ((32 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L62"
                    if (_i != (_end)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L63"
                        continue;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L66"
            return go._internal.errors.Errors_new_.new_(("mime: invalid boundary character" : go.GoString));
        };
        (@:checkr _w ?? throw "null pointer dereference")._boundary = _boundary?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L69"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function boundary( _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>):go.GoString {
        @:recv var _w:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L36"
        return (@:checkr _w ?? throw "null pointer dereference")._boundary?.__copy__();
    }
}
