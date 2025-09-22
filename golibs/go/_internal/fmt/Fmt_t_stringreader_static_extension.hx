package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
@:keep @:allow(go._internal.fmt.Fmt.T_stringReader_asInterface) class T_stringReader_static_extension {
    @:keep
    @:pointer
    @:tdfield
    static public function read( _r:go.Pointer<go._internal.fmt.Fmt_t_stringreader.T_stringReader>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        _n = _b.__copyTo__(_r.value);
        _r.value = ((_r.value).__slice__(_n) : go._internal.fmt.Fmt_t_stringreader.T_stringReader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L89"
        if (_n == ((0 : go.GoInt))) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L92"
        return { _0 : _n, _1 : _err };
    }
}
