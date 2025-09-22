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
function _parseField(_v:go._internal.reflect.Reflect_value.Value, _bytes:go.Slice<go.GoUInt8>, _initOffset:go.GoInt, _params:go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _offset = (0 : go.GoInt), _err = (null : go.Error);
        _offset = _initOffset;
        var _fieldType = (_v.type() : go._internal.reflect.Reflect_type_.Type_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L683"
        if (_offset == ((_bytes.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L684"
            if (!go._internal.encoding.asn1.Asn1__setdefaultvalue._setDefaultValue(_v?.__copy__(), _params?.__copy__())) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("sequence truncated" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L687"
            return { _0 : _offset, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L691"
        {
            var _ifaceType = (_fieldType : go._internal.reflect.Reflect_type_.Type_);
            if (((_ifaceType.kind() == (20u32 : go._internal.reflect.Reflect_kind.Kind)) && (_ifaceType.numMethod() == (0 : go.GoInt)) : Bool)) {
                var _t:go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength = ({} : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsetagandlength._parseTagAndLength(_bytes, _offset);
                    _t = @:tmpset0 __tmp__._0?.__copy__();
                    _offset = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L694"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L695"
                    return { _0 : _offset, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L697"
                if (go._internal.encoding.asn1.Asn1__invalidlength._invalidLength(_offset, _t._length, (_bytes.length))) {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("data truncated" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L699"
                    return { _0 : _offset, _1 : _err };
                };
                var _result:go.AnyInterface = (null : go.AnyInterface);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L702"
                if ((!_t._isCompound && (_t._class == (0 : go.GoInt)) : Bool)) {
                    var _innerBytes = (_bytes.__slice__(_offset, (_offset + _t._length : go.GoInt)) : go.Slice<go.GoUInt8>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L704"
                    {
                        final __value__ = _t._tag;
                        if (__value__ == ((19 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseprintablestring._parsePrintableString(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((18 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsenumericstring._parseNumericString(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((22 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseia5string._parseIA5String(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((20 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parset61string._parseT61String(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((12 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseutf8string._parseUTF8String(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((2 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseint64._parseInt64(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((3 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebitstring._parseBitString(_innerBytes);
                                _result = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((6 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseobjectidentifier._parseObjectIdentifier(_innerBytes);
                                _result = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((23 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseutctime._parseUTCTime(_innerBytes);
                                _result = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((24 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsegeneralizedtime._parseGeneralizedTime(_innerBytes);
                                _result = new go.AnyInterface(go.Go.asInterface(@:tmpset0 __tmp__._0, _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((4 : go.GoInt))) {
                            _result = new go.AnyInterface(_innerBytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
                        } else if (__value__ == ((30 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebmpstring._parseBMPString(_innerBytes);
                                _result = new go.AnyInterface(@:tmpset0 __tmp__._0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else {};
                    };
                };
                _offset = (_offset + (_t._length) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L734"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L735"
                    return { _0 : _offset, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L737"
                if (({
                    final value = _result;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L738"
                    _v.set(go._internal.reflect.Reflect_valueof.valueOf(_result)?.__copy__());
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L740"
                return { _0 : _offset, _1 : _err };
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1__parsetagandlength._parseTagAndLength(_bytes, _offset), _t:go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength = __tmp__._0, _offset:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L744"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L745"
            return { _0 : _offset, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L747"
        if (_params._explicit) {
            var _expectedClass = (2 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L749"
            if (_params._application) {
                _expectedClass = (1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L752"
            if (_offset == ((_bytes.length))) {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("explicit tag has no child" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L754"
                return { _0 : _offset, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L756"
            if (((_t._class == (_expectedClass) && _t._tag == (_params._tag.value) : Bool) && (((_t._length == (0 : go.GoInt)) || _t._isCompound : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L757"
                if ((_fieldType.string() : String) == (go._internal.encoding.asn1.Asn1__rawvaluetype._rawValueType.string() : String)) {} else if ((_t._length > (0 : go.GoInt) : Bool)) {
                    {
                        var __tmp__ = go._internal.encoding.asn1.Asn1__parsetagandlength._parseTagAndLength(_bytes, _offset);
                        _t = @:tmpset0 __tmp__._0?.__copy__();
                        _offset = @:tmpset0 __tmp__._1;
                        _err = @:tmpset0 __tmp__._2;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L761"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L762"
                        return { _0 : _offset, _1 : _err };
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L765"
                    if (!((_fieldType.string() : String) == (go._internal.encoding.asn1.Asn1__flagtype._flagType.string() : String))) {
                        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("zero length explicit tag was not an asn1.Flag" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L767"
                        return { _0 : _offset, _1 : _err };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L769"
                    _v.setBool(true);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L770"
                    return { _0 : _offset, _1 : _err };
                };
            } else {
                var _ok = (go._internal.encoding.asn1.Asn1__setdefaultvalue._setDefaultValue(_v?.__copy__(), _params?.__copy__()) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L775"
                if (_ok) {
                    _offset = _initOffset;
                } else {
                    _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("explicitly tagged member didn\'t match" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L780"
                return { _0 : _offset, _1 : _err };
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1__getuniversaltype._getUniversalType(_fieldType), _matchAny:Bool = __tmp__._0, _universalTag:go.GoInt = __tmp__._1, _compoundType:Bool = __tmp__._2, _ok1:Bool = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L785"
        if (!_ok1) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(go._internal.fmt.Fmt_sprintf.sprintf(("unknown Go type: %v" : go.GoString), ({
                final __t__ = _fieldType;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))?.__copy__()) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L787"
            return { _0 : _offset, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L794"
        if (_universalTag == ((19 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L795"
            if (_t._class == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L796"
                {
                    final __value__ = _t._tag;
                    if (__value__ == ((22 : go.GoInt)) || __value__ == ((27 : go.GoInt)) || __value__ == ((20 : go.GoInt)) || __value__ == ((12 : go.GoInt)) || __value__ == ((18 : go.GoInt)) || __value__ == ((30 : go.GoInt))) {
                        _universalTag = _t._tag;
                    };
                };
            } else if (_params._stringType != ((0 : go.GoInt))) {
                _universalTag = _params._stringType;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L807"
        if (((_universalTag == ((23 : go.GoInt)) && _t._tag == ((24 : go.GoInt)) : Bool) && (_t._class == (0 : go.GoInt)) : Bool)) {
            _universalTag = (24 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L811"
        if (_params._set) {
            _universalTag = (17 : go.GoInt);
        };
        var _matchAnyClassAndTag = (_matchAny : Bool);
        var _expectedClass = (0 : go.GoInt);
        var _expectedTag = (_universalTag : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L819"
        if ((!_params._explicit && (_params._tag != null) : Bool)) {
            _expectedClass = (2 : go.GoInt);
            _expectedTag = _params._tag.value;
            _matchAnyClassAndTag = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L825"
        if (((!_params._explicit && _params._application : Bool) && (_params._tag != null) : Bool)) {
            _expectedClass = (1 : go.GoInt);
            _expectedTag = _params._tag.value;
            _matchAnyClassAndTag = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L831"
        if (((!_params._explicit && _params._private : Bool) && (_params._tag != null) : Bool)) {
            _expectedClass = (3 : go.GoInt);
            _expectedTag = _params._tag.value;
            _matchAnyClassAndTag = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L838"
        if (((!_matchAnyClassAndTag && (((_t._class != _expectedClass) || (_t._tag != _expectedTag) : Bool)) : Bool) || ((!_matchAny && (_t._isCompound != _compoundType) : Bool)) : Bool)) {
            var _ok = (go._internal.encoding.asn1.Asn1__setdefaultvalue._setDefaultValue(_v?.__copy__(), _params?.__copy__()) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L842"
            if (_ok) {
                _offset = _initOffset;
            } else {
                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(go._internal.fmt.Fmt_sprintf.sprintf(("tags don\'t match (%d vs %+v) %+v %s @%d" : go.GoString), new go.AnyInterface(_expectedTag, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go.Go.asInterface(_t, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_tagandlengthdott_tagandlength.__type__godot_internaldotencodingdotasn1dotAsn1_t_tagandlengthdotT_tagAndLength), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_tagandlengthdott_tagandlength.__type__godot_internaldotencodingdotasn1dotAsn1_t_tagandlengthdotT_tagAndLength)), new go.AnyInterface(go.Go.asInterface(_params, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_fieldparametersdott_fieldparameters.__type__godot_internaldotencodingdotasn1dotAsn1_t_fieldparametersdotT_fieldParameters), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_fieldparametersdott_fieldparameters.__type__godot_internaldotencodingdotasn1dotAsn1_t_fieldparametersdotT_fieldParameters)), new go.AnyInterface(_fieldType.name(), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_offset, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__()) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L847"
            return { _0 : _offset, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L849"
        if (go._internal.encoding.asn1.Asn1__invalidlength._invalidLength(_offset, _t._length, (_bytes.length))) {
            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(("data truncated" : go.GoString)) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L851"
            return { _0 : _offset, _1 : _err };
        };
        var _innerBytes = (_bytes.__slice__(_offset, (_offset + _t._length : go.GoInt)) : go.Slice<go.GoUInt8>);
        _offset = (_offset + (_t._length) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L857"
        {
            final __type__ = _v.addr().interface_();
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue }))) {
                var _v:go.Ref<go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = __type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>) : __type__.__underlying__().value);
                {
                    var __tmp__ = (new go._internal.encoding.asn1.Asn1_rawvalue.RawValue(_t._class, _t._tag, _t._isCompound, _innerBytes, (_bytes.__slice__(_initOffset, _offset) : go.Slice<go.GoUInt8>)) : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
                    var x = (_v : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
                    x.class_ = __tmp__?.class_;
                    x.tag = __tmp__?.tag;
                    x.isCompound = __tmp__?.isCompound;
                    x.bytes = __tmp__?.bytes;
                    x.fullBytes = __tmp__?.fullBytes;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L860"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier }))) {
                var _v:go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier> = __type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier>) : __type__.__underlying__().value);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parseobjectidentifier._parseObjectIdentifier(_innerBytes);
                    @:_3 _v.__setData__(@:tmpset0 __tmp__._0);
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L863"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_bitstringdotbitstring.__type__godot_internaldotencodingdotasn1dotAsn1_bitstringdotBitString }))) {
                var _v:go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString> = __type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.encoding.asn1.Asn1_bitstring.BitString>) : __type__.__underlying__().value);
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsebitstring._parseBitString(_innerBytes);
                    var x = _v;
                    x.bytes = @:tmpset0 __tmp__._0?.__copy__()?.bytes;
                    x.bitLength = @:tmpset0 __tmp__._0?.__copy__()?.bitLength;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L866"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }))) {
                var _v:go.Ref<go._internal.time.Time_time.Time> = __type__ == null ? (null : go.Ref<go._internal.time.Time_time.Time>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.time.Time_time.Time>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.time.Time_time.Time>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L868"
                if (_universalTag == ((23 : go.GoInt))) {
                    {
                        var __tmp__ = go._internal.encoding.asn1.Asn1__parseutctime._parseUTCTime(_innerBytes);
                        var x = _v;
                        x._wall = @:tmpset0 __tmp__._0?.__copy__()?._wall;
                        x._ext = @:tmpset0 __tmp__._0?.__copy__()?._ext;
                        x._loc = @:tmpset0 __tmp__._0?.__copy__()?._loc;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L870"
                    return { _0 : _offset, _1 : _err };
                };
                {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsegeneralizedtime._parseGeneralizedTime(_innerBytes);
                    var x = _v;
                    x._wall = @:tmpset0 __tmp__._0?.__copy__()?._wall;
                    x._ext = @:tmpset0 __tmp__._0?.__copy__()?._ext;
                    x._loc = @:tmpset0 __tmp__._0?.__copy__()?._loc;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L873"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_enumerateddotenumerated.__type__godot_internaldotencodingdotasn1dotAsn1_enumerateddotEnumerated }))) {
                var _v:go.Pointer<go._internal.encoding.asn1.Asn1_enumerated.Enumerated> = __type__ == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_enumerated.Enumerated>) : __type__.__underlying__() == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_enumerated.Enumerated>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_enumerated.Enumerated>) : __type__.__underlying__().value);
                var __tmp__ = go._internal.encoding.asn1.Asn1__parseint32._parseInt32(_innerBytes), _parsedInt:go.GoInt32 = __tmp__._0, _err1:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L876"
                if (_err1 == null) {
                    _v.value = (_parsedInt : go._internal.encoding.asn1.Asn1_enumerated.Enumerated);
                };
                _err = _err1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L880"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_flagdotflag.__type__godot_internaldotencodingdotasn1dotAsn1_flagdotFlag }))) {
                var _v:go.Pointer<go._internal.encoding.asn1.Asn1_flag.Flag> = __type__ == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_flag.Flag>) : __type__.__underlying__() == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_flag.Flag>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go._internal.encoding.asn1.Asn1_flag.Flag>) : __type__.__underlying__().value);
                _v.value = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L883"
                return { _0 : _offset, _1 : _err };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }))) {
                var _v:go.Pointer<go.Ref<go._internal.math.big.Big_int_.Int_>> = __type__ == null ? (null : go.Pointer<go.Ref<go._internal.math.big.Big_int_.Int_>>) : __type__.__underlying__() == null ? (null : go.Pointer<go.Ref<go._internal.math.big.Big_int_.Int_>>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Pointer<go.Ref<go._internal.math.big.Big_int_.Int_>>) : __type__.__underlying__().value);
                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebigint._parseBigInt(_innerBytes), _parsedInt:go.Ref<go._internal.math.big.Big_int_.Int_> = __tmp__._0, _err1:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L886"
                if (_err1 == null) {
                    _v.value = _parsedInt;
                };
                _err = _err1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L890"
                return { _0 : _offset, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L892"
        {
            var _val = (_v?.__copy__() : go._internal.reflect.Reflect_value.Value);
            {
                final __value__ = _val.kind();
                if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsebool._parseBool(_innerBytes), _parsedBool:Bool = __tmp__._0, _err1:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L895"
                    if (_err1 == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L896"
                        _val.setBool(_parsedBool);
                    };
                    _err = _err1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L899"
                    return { _0 : _offset, _1 : _err };
                } else if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L901"
                    if (_val.type().size() == ((new go.GoUIntptr(4) : go.GoUIntptr))) {
                        var __tmp__ = go._internal.encoding.asn1.Asn1__parseint32._parseInt32(_innerBytes), _parsedInt:go.GoInt32 = __tmp__._0, _err1:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L903"
                        if (_err1 == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L904"
                            _val.setInt((_parsedInt : go.GoInt64));
                        };
                        _err = _err1;
                    } else {
                        var __tmp__ = go._internal.encoding.asn1.Asn1__parseint64._parseInt64(_innerBytes), _parsedInt:go.GoInt64 = __tmp__._0, _err1:go.Error = __tmp__._1;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L909"
                        if (_err1 == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L910"
                            _val.setInt(_parsedInt);
                        };
                        _err = _err1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L914"
                    return { _0 : _offset, _1 : _err };
                } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    var _structType = (_fieldType : go._internal.reflect.Reflect_type_.Type_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L919"
                    {
                        var _i = (0 : go.GoInt);
                        while ((_i < _structType.numField() : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L920"
                            if (!_structType.field(_i).isExported()) {
                                _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("struct contains unexported fields" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L922"
                                return { _0 : _offset, _1 : _err };
                            };
                            _i++;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L926"
                    if (((_structType.numField() > (0 : go.GoInt) : Bool) && ((_structType.field((0 : go.GoInt)).type.string() : String) == (go._internal.encoding.asn1.Asn1__rawcontentstype._rawContentsType.string() : String)) : Bool)) {
                        var _bytes = (_bytes.__slice__(_initOffset, _offset) : go.Slice<go.GoUInt8>);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L929"
                        _val.field((0 : go.GoInt)).set(go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface((_bytes : go._internal.encoding.asn1.Asn1_rawcontent.RawContent), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawcontentdotrawcontent.__type__godot_internaldotencodingdotasn1dotAsn1_rawcontentdotRawContent)))?.__copy__());
                    };
                    var _innerOffset = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L933"
                    {
                        var _i = (0 : go.GoInt);
                        while ((_i < _structType.numField() : Bool)) {
                            var _field = (_structType.field(_i).__copy__() : go._internal.reflect.Reflect_structfield.StructField);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L935"
                            if (((_i == (0 : go.GoInt)) && ((_field.type.string() : String) == (go._internal.encoding.asn1.Asn1__rawcontentstype._rawContentsType.string() : String)) : Bool)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L936"
                                {
                                    _i++;
                                    continue;
                                };
                            };
{
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsefield._parseField(_val.field(_i).__copy__(), _innerBytes, _innerOffset, go._internal.encoding.asn1.Asn1__parsefieldparameters._parseFieldParameters(_field.tag.get(("asn1" : go.GoString)).__copy__()).__copy__());
                                _innerOffset = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._1;
                            };
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L939"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L940"
                                return { _0 : _offset, _1 : _err };
                            };
                            _i++;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L946"
                    return { _0 : _offset, _1 : _err };
                } else if (__value__ == ((23u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    var _sliceType = (_fieldType : go._internal.reflect.Reflect_type_.Type_);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L949"
                    if (_sliceType.elem().kind() == ((8u32 : go._internal.reflect.Reflect_kind.Kind))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L950"
                        _val.set(go._internal.reflect.Reflect_makeslice.makeSlice(_sliceType, (_innerBytes.length), (_innerBytes.length))?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L951"
                        go._internal.reflect.Reflect_copy.copy(_val?.__copy__(), go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface(_innerBytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))))?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L952"
                        return { _0 : _offset, _1 : _err };
                    };
                    var __tmp__ = go._internal.encoding.asn1.Asn1__parsesequenceof._parseSequenceOf(_innerBytes, _sliceType, _sliceType.elem()), _newSlice:go._internal.reflect.Reflect_value.Value = __tmp__._0, _err1:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L955"
                    if (_err1 == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L956"
                        _val.set(_newSlice?.__copy__());
                    };
                    _err = _err1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L959"
                    return { _0 : _offset, _1 : _err };
                } else if (__value__ == ((24u32 : go._internal.reflect.Reflect_kind.Kind))) {
                    var _v:go.GoString = ("" : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L962"
                    {
                        final __value__ = _universalTag;
                        if (__value__ == ((19 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseprintablestring._parsePrintableString(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((18 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsenumericstring._parseNumericString(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((22 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseia5string._parseIA5String(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((20 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parset61string._parseT61String(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((12 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parseutf8string._parseUTF8String(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((27 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parset61string._parseT61String(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else if (__value__ == ((30 : go.GoInt))) {
                            {
                                var __tmp__ = go._internal.encoding.asn1.Asn1__parsebmpstring._parseBMPString(_innerBytes);
                                _v = @:tmpset0 __tmp__._0?.__copy__();
                                _err = @:tmpset0 __tmp__._1;
                            };
                        } else {
                            _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError(go._internal.fmt.Fmt_sprintf.sprintf(("internal error: unknown string type %d" : go.GoString), new go.AnyInterface(_universalTag, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__()) : go._internal.encoding.asn1.Asn1_syntaxerror.SyntaxError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_syntaxerrordotsyntaxerror.__type__godot_internaldotencodingdotasn1dotAsn1_syntaxerrordotSyntaxError);
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L985"
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L986"
                        _val.setString(_v?.__copy__());
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L988"
                    return { _0 : _offset, _1 : _err };
                };
            };
        };
        _err = go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError((("unsupported: " : go.GoString) + (_v.type().string() : go.GoString)?.__copy__() : go.GoString)?.__copy__()) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/asn1.go#L991"
        return { _0 : _offset, _1 : _err };
    }
