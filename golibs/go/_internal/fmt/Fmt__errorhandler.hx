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
function _errorHandler(_errp:go.Ref<go.Error>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1058"
        {
            var _e = ({
                final r = go.Go.recover_exception;
                go.Go.recover_exception = null;
                r;
            } : go.AnyInterface);
            if (({
                final value = _e;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1059"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(_e, _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_scanerrordott_scanerror.__type__godot_internaldotfmtdotFmt_t_scanerrordotT_scanError) : go._internal.fmt.Fmt_t_scanerror.T_scanError), _1 : true };
                    } catch(__exception__) {
                        { _0 : ({} : go._internal.fmt.Fmt_t_scanerror.T_scanError), _1 : false };
                    }, _se = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        {
                            var __tmp__ = _se._err;
                            var x = (_errp : go.Error);
                            x.error = __tmp__.error;
                        };
                    } else {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(_e, _internal.gotype.Gotype___type__godoterror.__type__godotError) : go.Error), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Error), _1 : false };
                        }, _eof = __tmp__._0, _ok = __tmp__._1;
                        if ((_ok && (({
                            final __t__ = _eof;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) == ({
                            final __t__ = go._internal.io.Io_eof.eOF;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })) : Bool)) {
                            {
                                var __tmp__ = _eof;
                                var x = (_errp : go.Error);
                                x.error = __tmp__.error;
                            };
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L1064"
                            throw ({
                                final __t__ = _e;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.interfaceType(true, []))).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            });
                        };
                    };
                };
            };
        };
    }
