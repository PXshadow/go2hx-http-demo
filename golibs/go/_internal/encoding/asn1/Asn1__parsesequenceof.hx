package go._internal.encoding.asn1;
import go._internal.math.big.Big;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.errors.Errors;
import go._internal.unicode.utf16.Utf16;
import go._internal.strings.Strings;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
import go._internal.bytes.Bytes;
function _parseSequenceOf(_bytes:go.Slice<go.GoUInt8>, _sliceType:go._internal.reflect.Reflect_type_.Type_, _elemType:go._internal.reflect.Reflect_type_.Type_):{ var _0 : go._internal.reflect.Reflect_value.Value; var _1 : go.Error; } {
        var _ret = ({} : go._internal.reflect.Reflect_value.Value), _err = (null : go.Error);
        var __tmp__ = go._internal.encoding.asn1.Asn1__getuniversaltype._getUniversalType(_elemType), _matchAny:Bool = __tmp__._0, _expectedTag:go.GoInt = __tmp__._1, _compoundType:Bool = __tmp__._2, _ok:Bool = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L610"
        if (!_ok) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("unknown Go type for slice" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L612"
            return { _0 : _ret, _1 : _err };
        };
        var _numElements = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L618"
        {
            var _offset = (0 : go.GoInt);
            while ((_offset < (_bytes.length) : Bool)) {
                var _t:go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength = ({} : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsetagandlength._parseTagAndLength(_bytes, _offset);
                    _t = @:tmpset0 __tmp__._0?.__copy__();
                    _offset = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L621"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L622"
                    return { _0 : _ret, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L624"
                {
                    final __value__ = _t._tag;
                    if (__value__ == ((22 : go.GoInt)) || __value__ == ((27 : go.GoInt)) || __value__ == ((20 : go.GoInt)) || __value__ == ((12 : go.GoInt)) || __value__ == ((18 : go.GoInt)) || __value__ == ((30 : go.GoInt))) {
                        _t._tag = (19 : go.GoInt);
                    } else if (__value__ == ((24 : go.GoInt)) || __value__ == ((23 : go.GoInt))) {
                        _t._tag = (23 : go.GoInt);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L635"
                if ((!_matchAny && (((_t._class != ((0 : go.GoInt)) || _t._isCompound != (_compoundType) : Bool) || (_t._tag != _expectedTag) : Bool)) : Bool)) {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("sequence tag mismatch" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L637"
                    return { _0 : _ret, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L639"
                if (go._internal.encoding.asn1.Asn1__invalidlength._invalidLength(_offset, _t._length, (_bytes.length))) {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("truncated sequence" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L641"
                    return { _0 : _ret, _1 : _err };
                };
                _offset = (_offset + (_t._length) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L644"
                _numElements++;
            };
        };
        _ret = go._internal.reflect.Reflect_makeslice.makeSlice(_sliceType, _numElements, _numElements)?.__copy__();
        var _params = (new go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters() : go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters);
        var _offset = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L649"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _numElements : Bool)) {
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsefield._parseField(_ret.index(_i).__copy__(), _bytes, _offset, _params.__copy__());
                    _offset = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L651"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L652"
                    return { _0 : _ret, _1 : _err };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L655"
        return { _0 : _ret, _1 : _err };
    }
