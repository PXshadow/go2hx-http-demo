package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _formatDigits(_dst:go.Slice<go.GoUInt8>, _shortest:Bool, _neg:Bool, _digs:go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice, _prec:go.GoInt, _fmt:go.GoUInt8):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L200"
        {
            final __value__ = _fmt;
            if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L202"
                return go._internal.strconv.Strconv__fmte._fmtE(_dst, _neg, _digs?.__copy__(), _prec, _fmt);
            } else if (__value__ == ((102 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L204"
                return go._internal.strconv.Strconv__fmtf._fmtF(_dst, _neg, _digs?.__copy__(), _prec);
            } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                var _eprec = (_prec : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L208"
                if (((_eprec > _digs._nd : Bool) && (_digs._nd >= _digs._dp : Bool) : Bool)) {
                    _eprec = _digs._nd;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L214"
                if (_shortest) {
                    _eprec = (6 : go.GoInt);
                };
                var _exp = (_digs._dp - (1 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L218"
                if (((_exp < (-4 : go.GoInt) : Bool) || (_exp >= _eprec : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L219"
                    if ((_prec > _digs._nd : Bool)) {
                        _prec = _digs._nd;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L222"
                    return go._internal.strconv.Strconv__fmte._fmtE(_dst, _neg, _digs?.__copy__(), (_prec - (1 : go.GoInt) : go.GoInt), ((_fmt + (101 : go.GoUInt8) : go.GoUInt8) - (103 : go.GoUInt8) : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L224"
                if ((_prec > _digs._dp : Bool)) {
                    _prec = _digs._nd;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L227"
                return go._internal.strconv.Strconv__fmtf._fmtF(_dst, _neg, _digs?.__copy__(), go._internal.strconv.Strconv__max._max((_prec - _digs._dp : go.GoInt), (0 : go.GoInt)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L231"
        return (_dst.__append__((37 : go.GoUInt8), _fmt) : go.Slice<go.GoUInt8>);
    }
