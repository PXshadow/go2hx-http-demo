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
function _makeField(_v:go._internal.reflect.Reflect_value.Value, _params:go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters):{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } {
        var _e = (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L580"
        if (!_v.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L581"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go._internal.fmt.Fmt_errorf.errorf(("asn1: cannot marshal nil value" : go.GoString)) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L584"
        if (((_v.kind() == (20u32 : go._internal.reflect.Reflect_kind.Kind)) && (_v.type().numMethod() == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L585"
            return ({
                @:explicitConversion final __tmp__ = go._internal.encoding.asn1.Asn1__makefield._makeField(_v.elem()?.__copy__(), _params?.__copy__());
                { _0 : __tmp__._0, _1 : __tmp__._1 };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L588"
        if (((_v.kind() == ((23u32 : go._internal.reflect.Reflect_kind.Kind)) && _v.len() == ((0 : go.GoInt)) : Bool) && _params._omitEmpty : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L589"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder(0, 0) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L592"
        if (((_params._optional && _params._defaultValue != null : Bool) && go._internal.encoding.asn1.Asn1__canhavedefaultvalue._canHaveDefaultValue(_v.kind()) : Bool)) {
            var _defaultValue = (go._internal.reflect.Reflect_new_.new_(_v.type()).elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L594"
            _defaultValue.setInt(_params._defaultValue.value);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L596"
            if (go._internal.reflect.Reflect_deepequal.deepEqual(_v.interface_(), _defaultValue.interface_())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L597"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder(0, 0) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
                    _e = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L604"
        if ((_params._optional && (_params._defaultValue == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L605"
            if (go._internal.reflect.Reflect_deepequal.deepEqual(_v.interface_(), go._internal.reflect.Reflect_zero.zero(_v.type()).interface_())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L606"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder(0, 0) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
                    _e = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L610"
        if ((_v.type().string() : String) == (go._internal.encoding.asn1.Asn1__rawvaluetype._rawValueType.string() : String)) {
            var _rv = ((go.Go.typeAssert(_v.interface_(), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawvaluedotrawvalue.__type__godot_internaldotencodingdotasn1dotAsn1_rawvaluedotRawValue) : go._internal.encoding.asn1.Asn1_rawvalue.RawValue)?.__copy__() : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L612"
            if ((_rv.fullBytes.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L613"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface((_rv.fullBytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder), _1 : (null : go.Error) };
                    _e = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            var _t = (go.Go.setRef(({} : go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })) : go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder>);
            (@:checkr _t ?? throw "null pointer dereference")._tag = go.Go.asInterface((go._internal.encoding.asn1.Asn1__appendtagandlength._appendTagAndLength(((@:checkr _t ?? throw "null pointer dereference")._scratch.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (new go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength(_rv.class_, _rv.tag, (_rv.bytes.length), _rv.isCompound) : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength)) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder);
            (@:checkr _t ?? throw "null pointer dereference")._body = go.Go.asInterface((_rv.bytes : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L621"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })), _1 : (null : go.Error) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1__getuniversaltype._getUniversalType(_v.type()), _matchAny:Bool = __tmp__._0, _tag:go.GoInt = __tmp__._1, _isCompound:Bool = __tmp__._2, _ok:Bool = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L625"
        if ((!_ok || _matchAny : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L626"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(go._internal.fmt.Fmt_sprintf.sprintf(("unknown Go type: %v" : go.GoString), ({
                    final __t__ = _v.type();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__()) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L629"
        if (((_params._timeType != (0 : go.GoInt)) && (_tag != (23 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L630"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("explicit time type given to non-time member" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L633"
        if (((_params._stringType != (0 : go.GoInt)) && (_tag != (19 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L634"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("explicit string type given to non-string member" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L637"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                {
                    final __value__ = _tag;
                    if (__value__ == ((19 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L639"
                        if (_params._stringType == ((0 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L643"
                            if ((_v.string() : go.GoString) != null) for (__0 => _r in (_v.string() : go.GoString)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L644"
                                if (((_r >= (128 : go.GoInt32) : Bool) || !go._internal.encoding.asn1.Asn1__isprintable._isPrintable((_r : go.GoUInt8), false, false) : Bool)) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L645"
                                    if (!go._internal.unicode.utf8.Utf8_validstring.validString((_v.string() : go.GoString)?.__copy__())) {
                                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L646"
                                        return {
                                            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go._internal.errors.Errors_new_.new_(("asn1: string not valid UTF-8" : go.GoString)) };
                                            _e = __tmp__._0;
                                            _err = __tmp__._1;
                                            __tmp__;
                                        };
                                    };
                                    _tag = (12 : go.GoInt);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L649"
                                    break;
                                };
                            };
                        } else {
                            _tag = _params._stringType;
                        };
                        break;
                    } else if (__value__ == ((23 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L656"
                        if (((_params._timeType == (24 : go.GoInt)) || go._internal.encoding.asn1.Asn1__outsideutcrange._outsideUTCRange((go.Go.typeAssert(_v.interface_(), _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime) : go._internal.time.Time_time.Time)?.__copy__()) : Bool)) {
                            _tag = (24 : go.GoInt);
                        };
                        break;
                    };
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L661"
        if (_params._set) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L662"
            if (_tag != ((16 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L663"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : go.Go.asInterface((new go._internal.encoding.asn1.Asn1_structuralerror.StructuralError(("non sequence tagged as set" : go.GoString)) : go._internal.encoding.asn1.Asn1_structuralerror.StructuralError), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_structuralerrordotstructuralerror.__type__godot_internaldotencodingdotasn1dotAsn1_structuralerrordotStructuralError) };
                    _e = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            _tag = (17 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L673"
        if (((_tag == (17 : go.GoInt)) && !_params._set : Bool)) {
            _params._set = true;
        };
        var _t = (go.Go.setRef(({} : go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })) : go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder>);
        {
            var __tmp__ = go._internal.encoding.asn1.Asn1__makebody._makeBody(_v?.__copy__(), _params?.__copy__());
            (@:checkr _t ?? throw "null pointer dereference")._body = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L680"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L681"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : (null : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder), _1 : _err };
                _e = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _bodyLen = ((@:checkr _t ?? throw "null pointer dereference")._body.len() : go.GoInt);
        var _class = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L687"
        if (_params._tag != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L688"
            if (_params._application) {
                _class = (1 : go.GoInt);
            } else if (_params._private) {
                _class = (3 : go.GoInt);
            } else {
                _class = (2 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L696"
            if (_params._explicit) {
                (@:checkr _t ?? throw "null pointer dereference")._tag = go.Go.asInterface((go._internal.encoding.asn1.Asn1__appendtagandlength._appendTagAndLength(((@:checkr _t ?? throw "null pointer dereference")._scratch.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (new go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength((0 : go.GoInt), _tag, _bodyLen, _isCompound) : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength)) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder);
                var _tt = (go.Go.setRef(({} : go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })) : go.Ref<go._internal.encoding.asn1.Asn1_t_taggedencoder.T_taggedEncoder>);
                (@:checkr _tt ?? throw "null pointer dereference")._body = go.Go.asInterface(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder }));
                (@:checkr _tt ?? throw "null pointer dereference")._tag = go.Go.asInterface((go._internal.encoding.asn1.Asn1__appendtagandlength._appendTagAndLength(((@:checkr _tt ?? throw "null pointer dereference")._scratch.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ({ _class : _class, _tag : _params._tag.value, _length : (_bodyLen + (@:checkr _t ?? throw "null pointer dereference")._tag.len() : go.GoInt), _isCompound : true } : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength)) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L710"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface(_tt, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })), _1 : (null : go.Error) };
                    _e = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            _tag = _params._tag.value;
        };
        (@:checkr _t ?? throw "null pointer dereference")._tag = go.Go.asInterface((go._internal.encoding.asn1.Asn1__appendtagandlength._appendTagAndLength(((@:checkr _t ?? throw "null pointer dereference")._scratch.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (new go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength(_class, _tag, _bodyLen, _isCompound) : go._internal.encoding.asn1.Asn1_t_tagandlength.T_tagAndLength)) : go._internal.encoding.asn1.Asn1_t_bytesencoder.T_bytesEncoder), _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_bytesencoderdott_bytesencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_bytesencoderdotT_bytesEncoder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/marshal.go#L719"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.encoding.asn1.Asn1_t_encoder.T_encoder; var _1 : go.Error; } = { _0 : go.Go.asInterface(_t, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_t_taggedencoderdott_taggedencoder.__type__godot_internaldotencodingdotasn1dotAsn1_t_taggedencoderdotT_taggedEncoder })), _1 : (null : go.Error) };
            _e = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
