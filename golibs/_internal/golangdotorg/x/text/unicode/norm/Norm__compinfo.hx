package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _compInfo(_v:go.GoUInt16, _sz:go.GoInt):_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L244"
        if (_v == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L245"
            return ({ _size : (_sz : go.GoUInt8) } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        } else if ((_v >= (32768 : go.GoUInt16) : Bool)) {
            var _p = ({ _size : (_sz : go.GoUInt8), _ccc : (_v : go.GoUInt8), _tccc : (_v : go.GoUInt8), _flags : ((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo) } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L253"
            if (((_p._ccc > (0 : go.GoUInt8) : Bool) || _p._combinesBackward() : Bool)) {
                _p._nLead = ((_p._flags & (3 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo) : go.GoUInt8);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L256"
            return _p?.__copy__();
        };
        var _h = (_internal.golangdotorg.x.text.unicode.norm.Norm__decomps._decomps[(_v : go.GoInt)] : go.GoUInt8);
        var _f = (((((_h & (192 : go.GoUInt8) : go.GoUInt8) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo) >> (2i64 : go.GoUInt64) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo)) | (4 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo);
        var _p = ({ _size : (_sz : go.GoUInt8), _flags : _f, _index : _v } : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L262"
        if ((_v >= (11733 : go.GoUInt16) : Bool)) {
            _v = (_v + ((((_h & (63 : go.GoUInt8) : go.GoUInt8) : go.GoUInt16) + (1 : go.GoUInt16) : go.GoUInt16)) : go.GoUInt16);
            var _c = (_internal.golangdotorg.x.text.unicode.norm.Norm__decomps._decomps[(_v : go.GoInt)] : go.GoUInt8);
            _p._tccc = (_c >> (2i64 : go.GoUInt64) : go.GoUInt8);
            _p._flags = (_p._flags | (((_c & (3 : go.GoUInt8) : go.GoUInt8) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo)) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L267"
            if ((_v >= (19183 : go.GoUInt16) : Bool)) {
                _p._nLead = (_c & (3 : go.GoUInt8) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L269"
                if ((_v >= (19424 : go.GoUInt16) : Bool)) {
                    _p._flags = (_p._flags & ((3 : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo)) : _internal.golangdotorg.x.text.unicode.norm.Norm_t_qcinfo.T_qcInfo);
                    _p._index = (0 : go.GoUInt16);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L273"
                    return _p?.__copy__();
                };
                _p._ccc = _internal.golangdotorg.x.text.unicode.norm.Norm__decomps._decomps[((_v + (1 : go.GoUInt16) : go.GoUInt16) : go.GoInt)];
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/forminfo.go#L278"
        return _p?.__copy__();
    }
