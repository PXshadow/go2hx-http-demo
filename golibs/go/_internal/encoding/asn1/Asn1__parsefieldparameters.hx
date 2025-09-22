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
function _parseFieldParameters(_str:go.GoString):go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters {
        var _ret = ({} : go._internal.encoding.asn1.Asn1_t_fieldparameters.T_fieldParameters);
        var _part:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L96"
        while (((_str.length) > (0 : go.GoInt) : Bool)) {
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_str?.__copy__(), ("," : go.GoString));
                _part = @:tmpset0 __tmp__._0?.__copy__();
                _str = @:tmpset0 __tmp__._1?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L98"
            if (_part == (("optional" : go.GoString))) {
                _ret._optional = true;
            } else if (_part == (("explicit" : go.GoString))) {
                _ret._explicit = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L103"
                if (_ret._tag == null) {
                    _ret._tag = go.Go.pointer((0 : go.GoInt));
                };
            } else if (_part == (("generalized" : go.GoString))) {
                _ret._timeType = (24 : go.GoInt);
            } else if (_part == (("utc" : go.GoString))) {
                _ret._timeType = (23 : go.GoInt);
            } else if (_part == (("ia5" : go.GoString))) {
                _ret._stringType = (22 : go.GoInt);
            } else if (_part == (("printable" : go.GoString))) {
                _ret._stringType = (19 : go.GoInt);
            } else if (_part == (("numeric" : go.GoString))) {
                _ret._stringType = (18 : go.GoInt);
            } else if (_part == (("utf8" : go.GoString))) {
                _ret._stringType = (12 : go.GoInt);
            } else if (go._internal.strings.Strings_hasprefix.hasPrefix(_part?.__copy__(), ("default:" : go.GoString))) {
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt((_part.__slice__((8 : go.GoInt)) : go.GoString)?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _i:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L120"
                if (_err == null) {
                    _ret._defaultValue = go.Go.pointer((0 : go.GoInt64));
                    _ret._defaultValue.value = _i;
                };
            } else if (go._internal.strings.Strings_hasprefix.hasPrefix(_part?.__copy__(), ("tag:" : go.GoString))) {
                var __tmp__ = go._internal.strconv.Strconv_atoi.atoi((_part.__slice__((4 : go.GoInt)) : go.GoString)?.__copy__()), _i:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L126"
                if (_err == null) {
                    _ret._tag = go.Go.pointer((0 : go.GoInt));
                    _ret._tag.value = _i;
                };
            } else if (_part == (("set" : go.GoString))) {
                _ret._set = true;
            } else if (_part == (("application" : go.GoString))) {
                _ret._application = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L134"
                if (_ret._tag == null) {
                    _ret._tag = go.Go.pointer((0 : go.GoInt));
                };
            } else if (_part == (("private" : go.GoString))) {
                _ret._private = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L139"
                if (_ret._tag == null) {
                    _ret._tag = go.Go.pointer((0 : go.GoInt));
                };
            } else if (_part == (("omitempty" : go.GoString))) {
                _ret._omitEmpty = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/asn1/common.go#L146"
        return _ret;
    }
