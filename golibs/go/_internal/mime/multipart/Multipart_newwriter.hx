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
function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L28"
        return (go.Go.setRef(({ _w : _w, _boundary : go._internal.mime.multipart.Multipart__randomboundary._randomBoundary()?.__copy__() } : go._internal.mime.multipart.Multipart_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_writerdotwriter.__type__godot_internaldotmimedotmultipartdotMultipart_writerdotWriter })) : go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>);
    }
