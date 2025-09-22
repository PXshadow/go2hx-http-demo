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
@:keep @:allow(go._internal.mime.multipart.Multipart.T_partReader_asInterface) class T_partReader_static_extension {
    @:keep
    @:tdfield
    static public function read( _pr:go._internal.mime.multipart.Multipart_t_partreader.T_partReader, _d:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _pr:go._internal.mime.multipart.Multipart_t_partreader.T_partReader = _pr?.__copy__();
        var _p = _pr._p;
        var _br = (@:checkr (@:checkr _p ?? throw "null pointer dereference")._mr ?? throw "null pointer dereference")._bufReader;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L200"
        while ((((@:checkr _p ?? throw "null pointer dereference")._n == (0 : go.GoInt)) && ((@:checkr _p ?? throw "null pointer dereference")._err == null) : Bool)) {
            var __tmp__ = _br.peek(_br.buffered()), _peek:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
            {
                var __tmp__ = go._internal.mime.multipart.Multipart__scanuntilboundary._scanUntilBoundary(_peek, (@:checkr (@:checkr _p ?? throw "null pointer dereference")._mr ?? throw "null pointer dereference")._dashBoundary, (@:checkr (@:checkr _p ?? throw "null pointer dereference")._mr ?? throw "null pointer dereference")._nlDashBoundary, (@:checkr _p ?? throw "null pointer dereference")._total, (@:checkr _p ?? throw "null pointer dereference")._readErr);
                (@:checkr _p ?? throw "null pointer dereference")._n = @:tmpset0 __tmp__._0;
                (@:checkr _p ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L203"
            if ((((@:checkr _p ?? throw "null pointer dereference")._n == (0 : go.GoInt)) && ((@:checkr _p ?? throw "null pointer dereference")._err == null) : Bool)) {
                {
                    var __tmp__ = _br.peek(((_peek.length) + (1 : go.GoInt) : go.GoInt));
                    (@:checkr _p ?? throw "null pointer dereference")._readErr = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L206"
                if (({
                    final __t__ = (@:checkr _p ?? throw "null pointer dereference")._readErr;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    (@:checkr _p ?? throw "null pointer dereference")._readErr = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L213"
        if ((@:checkr _p ?? throw "null pointer dereference")._n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L214"
            return { _0 : (0 : go.GoInt), _1 : (@:checkr _p ?? throw "null pointer dereference")._err };
        };
        var _n = (_d.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L217"
        if ((_n > (@:checkr _p ?? throw "null pointer dereference")._n : Bool)) {
            _n = (@:checkr _p ?? throw "null pointer dereference")._n;
        };
        {
            var __tmp__ = _br.read((_d.__slice__(0, _n) : go.Slice<go.GoUInt8>));
            _n = @:tmpset0 __tmp__._0;
        };
        (@:checkr _p ?? throw "null pointer dereference")._total = ((@:checkr _p ?? throw "null pointer dereference")._total + ((_n : go.GoInt64)) : go.GoInt64);
        (@:checkr _p ?? throw "null pointer dereference")._n = ((@:checkr _p ?? throw "null pointer dereference")._n - (_n) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L223"
        if ((@:checkr _p ?? throw "null pointer dereference")._n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L224"
            return { _0 : _n, _1 : (@:checkr _p ?? throw "null pointer dereference")._err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L226"
        return { _0 : _n, _1 : (null : go.Error) };
    }
}
