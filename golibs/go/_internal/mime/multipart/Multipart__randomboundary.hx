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
function _randomBoundary():go.GoString {
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(30, 30).__setNumber32__();
        var __tmp__ = go._internal.io.Io_readfull.readFull(go._internal.crypto.rand.Rand_reader.reader, (_buf.__slice__(0) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L87"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L88"
            throw ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/writer.go#L90"
        return go._internal.fmt.Fmt_sprintf.sprintf(("%x" : go.GoString), new go.AnyInterface((_buf.__slice__(0) : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))))?.__copy__();
    }
