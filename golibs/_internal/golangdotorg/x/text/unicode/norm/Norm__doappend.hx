package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _doAppend(_rb:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer>, _out:go.Slice<go.GoUInt8>, _p:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L217"
        _rb._setFlusher(_out, _internal.golangdotorg.x.text.unicode.norm.Norm__appendflush._appendFlush);
        var __tv0 = ((@:checkr _rb ?? throw "null pointer dereference")._src?.__copy__() : _internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input), __tv1 = ((@:checkr _rb ?? throw "null pointer dereference")._nsrc : go.GoInt);
var _n = __tv1, _src = __tv0;
        var _doMerge = ((_out.length) > (0 : go.GoInt) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L220"
        {
            var _q = (_src._skipContinuationBytes(_p) : go.GoInt);
            if ((_q > _p : Bool)) {
                (@:checkr _rb ?? throw "null pointer dereference")._out = _src._appendSlice((@:checkr _rb ?? throw "null pointer dereference")._out, _p, _q);
                _p = _q;
                _doMerge = _internal.golangdotorg.x.text.unicode.norm.Norm__patchtail._patchTail(_rb);
            };
        };
        var _fd = (go.Go.setRef((@:checkr _rb ?? throw "null pointer dereference")._f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_forminfodott_forminfo.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_forminfodotT_formInfo })) : go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfo.T_formInfo>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L227"
        if (_doMerge) {
            var _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties = ({} : _internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L229"
            if ((_p < _n : Bool)) {
                _info = (@:checkr _fd ?? throw "null pointer dereference")._info(_src?.__copy__(), _p)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L231"
                if ((!_info.boundaryBefore() || (_info._nLeadingNonStarters() > (0 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L232"
                    if (_p == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L233"
                        _internal.golangdotorg.x.text.unicode.norm.Norm__decomposetolastboundary._decomposeToLastBoundary(_rb);
                    };
                    _p = _internal.golangdotorg.x.text.unicode.norm.Norm__decomposesegment._decomposeSegment(_rb, _p, true);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L238"
            if (_info._size == ((0 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L239"
                _rb._doFlush();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L241"
                return _src._appendSlice((@:checkr _rb ?? throw "null pointer dereference")._out, _p, _n);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L243"
            if (((@:checkr _rb ?? throw "null pointer dereference")._nrune > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L244"
                return _internal.golangdotorg.x.text.unicode.norm.Norm__doappendinner._doAppendInner(_rb, _p);
            };
        };
        _p = _internal.golangdotorg.x.text.unicode.norm.Norm__appendquick._appendQuick(_rb, _p);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/normalize.go#L248"
        return _internal.golangdotorg.x.text.unicode.norm.Norm__doappendinner._doAppendInner(_rb, _p);
    }
