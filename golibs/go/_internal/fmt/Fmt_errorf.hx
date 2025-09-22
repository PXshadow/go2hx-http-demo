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
function errorf(_format:go.GoString, _a:haxe.Rest<go.AnyInterface>):go.Error {
        var _a = new go.Slice<go.AnyInterface>(_a.length, 0, ..._a);
        var _p = go._internal.fmt.Fmt__newprinter._newPrinter();
        (@:checkr _p ?? throw "null pointer dereference")._wrapErrs = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L25"
        _p._doPrintf(_format?.__copy__(), _a);
        var _s = (((@:checkr _p ?? throw "null pointer dereference")._buf : go.GoString)?.__copy__() : go.GoString);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L28"
        {
            final __value__ = ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs.length);
            if (__value__ == ((0 : go.GoInt))) {
                _err = go._internal.errors.Errors_new_.new_(_s?.__copy__());
            } else if (__value__ == ((1 : go.GoInt))) {
                var _w = (go.Go.setRef(({ _msg : _s?.__copy__() } : go._internal.fmt.Fmt_t_wraperror.T_wrapError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_wraperrordott_wraperror.__type__godot_internaldotfmtdotFmt_t_wraperrordotT_wrapError })) : go.Ref<go._internal.fmt.Fmt_t_wraperror.T_wrapError>);
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(_a[((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs[(0 : go.GoInt)] : go.GoInt)], _internal.gotype.Gotype___type__godoterror.__type__godotError) : go.Error), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Error), _1 : false };
                    };
                    (@:checkr _w ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._0;
                };
                _err = go.Go.asInterface(_w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_wraperrordott_wraperror.__type__godot_internaldotfmtdotFmt_t_wraperrordotT_wrapError }));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L36"
                if ((@:checkr _p ?? throw "null pointer dereference")._reordered) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L37"
                    go._internal.sort.Sort_ints.ints((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs);
                };
                var _errs:go.Slice<go.Error> = (null : go.Slice<go.Error>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L40"
                if ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs != null) for (_i => _argNum in (@:checkr _p ?? throw "null pointer dereference")._wrappedErrs) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L41"
                    if (((_i > (0 : go.GoInt) : Bool) && ((@:checkr _p ?? throw "null pointer dereference")._wrappedErrs[(_i - (1 : go.GoInt) : go.GoInt)] == _argNum) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L42"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L44"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(_a[(_argNum : go.GoInt)], _internal.gotype.Gotype___type__godoterror.__type__godotError) : go.Error), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Error), _1 : false };
                        }, _e = __tmp__._0, _ok = __tmp__._1;
                        if (_ok) {
                            _errs = (_errs.__append__(_e) : go.Slice<go.Error>);
                        };
                    };
                };
                _err = go.Go.asInterface((go.Go.setRef((new go._internal.fmt.Fmt_t_wraperrors.T_wrapErrors(_s?.__copy__(), _errs) : go._internal.fmt.Fmt_t_wraperrors.T_wrapErrors), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_wraperrorsdott_wraperrors.__type__godot_internaldotfmtdotFmt_t_wraperrorsdotT_wrapErrors })) : go.Ref<go._internal.fmt.Fmt_t_wraperrors.T_wrapErrors>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_wraperrorsdott_wraperrors.__type__godot_internaldotfmtdotFmt_t_wraperrorsdotT_wrapErrors }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L50"
        _p._free();
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/errors.go#L51"
        return _err;
    }
