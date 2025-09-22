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
@:keep @:allow(go._internal.mime.multipart.Multipart.Form_asInterface) class Form_static_extension {
    @:keep
    @:tdfield
    static public function removeAll( _f:go.Ref<go._internal.mime.multipart.Multipart_form.Form>):go.Error {
        @:recv var _f:go.Ref<go._internal.mime.multipart.Multipart_form.Form> = _f;
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L242"
        if ((@:checkr _f ?? throw "null pointer dereference").file != null) for (__0 => _fhs in (@:checkr _f ?? throw "null pointer dereference").file) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L243"
            if (_fhs != null) for (__1 => _fh in _fhs) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L244"
                if ((@:checkr _fh ?? throw "null pointer dereference")._tmpfile != ((go.Go.str() : go.GoString))) {
                    var _e = (go._internal.os.Os_remove.remove((@:checkr _fh ?? throw "null pointer dereference")._tmpfile?.__copy__()) : go.Error);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L246"
                    if (((_e != null && !go._internal.errors.Errors_is_.is_(_e, go._internal.os.Os_errnotexist.errNotExist) : Bool) && (_err == null) : Bool)) {
                        _err = _e;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L252"
        return _err;
    }
}
