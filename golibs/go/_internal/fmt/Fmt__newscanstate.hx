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
function _newScanState(_r:go._internal.io.Io_reader.Reader, _nlIsSpace:Bool, _nlIsEnd:Bool):{ var _0 : go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>; var _1 : go._internal.fmt.Fmt_t_ssave.T_ssave; } {
        var _s = (null : go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>), _old = ({} : go._internal.fmt.Fmt_t_ssave.T_ssave);
        _s = (go.Go.typeAssert(go._internal.fmt.Fmt__ssfree._ssFree.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_ssdott_ss.__type__godot_internaldotfmtdotFmt_t_ssdotT_ss })) : go.Ref<go._internal.fmt.Fmt_t_ss.T_ss>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L385"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _r;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_runescannerdotrunescanner.__type__godot_internaldotiodotIo_runescannerdotRuneScanner) : go._internal.io.Io_runescanner.RuneScanner), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_runescanner.RuneScanner), _1 : false };
            }, _rs = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _s ?? throw "null pointer dereference")._rs = _rs;
            } else {
                (@:checkr _s ?? throw "null pointer dereference")._rs = go.Go.asInterface((go.Go.setRef(({ _reader : _r, _peekRune : (-1 : go.GoInt32) } : go._internal.fmt.Fmt_t_readrune.T_readRune), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_readrunedott_readrune.__type__godot_internaldotfmtdotFmt_t_readrunedotT_readRune })) : go.Ref<go._internal.fmt.Fmt_t_readrune.T_readRune>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotfmtdotfmt_t_readrunedott_readrune.__type__godot_internaldotfmtdotFmt_t_readrunedotT_readRune }));
            };
        };
        (@:checkr _s ?? throw "null pointer dereference")._ssave._nlIsSpace = _nlIsSpace;
        (@:checkr _s ?? throw "null pointer dereference")._ssave._nlIsEnd = _nlIsEnd;
        (@:checkr _s ?? throw "null pointer dereference")._atEOF = false;
        (@:checkr _s ?? throw "null pointer dereference")._ssave._limit = (1073741824 : go.GoInt);
        (@:checkr _s ?? throw "null pointer dereference")._ssave._argLimit = (1073741824 : go.GoInt);
        (@:checkr _s ?? throw "null pointer dereference")._ssave._maxWid = (1073741824 : go.GoInt);
        (@:checkr _s ?? throw "null pointer dereference")._ssave._validSave = true;
        (@:checkr _s ?? throw "null pointer dereference")._count = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/scan.go#L398"
        return { _0 : _s, _1 : _old };
    }
