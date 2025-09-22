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
function _newPart(_mr:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _rawPart:Bool, _maxMIMEHeaderSize:go.GoInt64, _maxMIMEHeaders:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } {
        var _bp = (go.Go.setRef(({ header : (({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go.GoMap<go.GoString, go.Slice<go.GoString>>), _mr : _mr } : go._internal.mime.multipart.Multipart_part.Part), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart })) : go.Ref<go._internal.mime.multipart.Multipart_part.Part>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L153"
        {
            var _err = (_bp._populateHeaders(_maxMIMEHeaderSize, _maxMIMEHeaders) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L154"
                return { _0 : null, _1 : _err };
            };
        };
        (@:checkr _bp ?? throw "null pointer dereference")._r = go.Go.asInterface((new go._internal.mime.multipart.Multipart_t_partreader.T_partReader(_bp) : go._internal.mime.multipart.Multipart_t_partreader.T_partReader), _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_partreaderdott_partreader.__type__godot_internaldotmimedotmultipartdotMultipart_t_partreaderdotT_partReader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L159"
        if (!_rawPart) {
            {};
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L161"
            if (go._internal.strings.Strings_equalfold.equalFold((@:checkr _bp ?? throw "null pointer dereference").header.get(("Content-Transfer-Encoding" : go.GoString))?.__copy__(), ("quoted-printable" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L162"
                (@:checkr _bp ?? throw "null pointer dereference").header.del(("Content-Transfer-Encoding" : go.GoString));
                (@:checkr _bp ?? throw "null pointer dereference")._r = go.Go.asInterface(go._internal.mime.quotedprintable.Quotedprintable_newreader.newReader((@:checkr _bp ?? throw "null pointer dereference")._r), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotquotedprintabledotquotedprintable_readerdotreader.__type__godot_internaldotmimedotquotedprintabledotQuotedprintable_readerdotReader }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L166"
        return { _0 : _bp, _1 : (null : go.Error) };
    }
