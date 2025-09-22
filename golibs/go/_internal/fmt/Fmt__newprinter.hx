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
function _newPrinter():go.Ref<go._internal.fmt.Fmt_t_pp.T_pp> {
        var _p = (go.Go.typeAssert(go._internal.fmt.Fmt__ppfree._ppFree.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ppdott_pp.__type__godot_internaldotfmtdotFmt_t_ppdotT_pp })) : go.Ref<go._internal.fmt.Fmt_t_pp.T_pp>);
        (@:checkr _p ?? throw "null pointer dereference")._panicking = false;
        (@:checkr _p ?? throw "null pointer dereference")._erroring = false;
        (@:checkr _p ?? throw "null pointer dereference")._wrapErrs = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L156"
        (@:checkr _p ?? throw "null pointer dereference")._fmt._init((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_bufferdott_buffer.__type__godot_internaldotfmtdotFmt_t_bufferdotT_buffer })) : go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L157"
        return _p;
    }
