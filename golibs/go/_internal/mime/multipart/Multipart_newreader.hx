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
function newReader(_r:go._internal.io.Io_reader.Reader, _boundary:go.GoString):go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> {
        var _b = (((("\r\n--" : go.GoString) + _boundary?.__copy__() : go.GoString) + ("--" : go.GoString)?.__copy__() : go.GoString) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L121"
        return (go.Go.setRef(({ _bufReader : go._internal.bufio.Bufio_newreadersize.newReaderSize(go.Go.asInterface((go.Go.setRef(({ _r : _r } : go._internal.mime.multipart.Multipart_t_stickyerrorreader.T_stickyErrorReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_stickyerrorreaderdott_stickyerrorreader.__type__godot_internaldotmimedotmultipartdotMultipart_t_stickyerrorreaderdotT_stickyErrorReader })) : go.Ref<go._internal.mime.multipart.Multipart_t_stickyerrorreader.T_stickyErrorReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_stickyerrorreaderdott_stickyerrorreader.__type__godot_internaldotmimedotmultipartdotMultipart_t_stickyerrorreaderdotT_stickyErrorReader })), (4096 : go.GoInt)), _nl : (_b.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>), _nlDashBoundary : (_b.__slice__(0, ((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>), _dashBoundaryDash : (_b.__slice__((2 : go.GoInt)) : go.Slice<go.GoUInt8>), _dashBoundary : (_b.__slice__((2 : go.GoInt), ((_b.length) - (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>) } : go._internal.mime.multipart.Multipart_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_readerdotreader.__type__godot_internaldotmimedotmultipartdotMultipart_readerdotReader })) : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>);
    }
