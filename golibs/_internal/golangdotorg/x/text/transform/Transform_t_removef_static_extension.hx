package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(_internal.golangdotorg.x.text.transform.Transform.T_removeF_asInterface) class T_removeF_static_extension {
    @:keep
    @:tdfield
    static public function transform( _t:_internal.golangdotorg.x.text.transform.Transform_t_removef.T_removeF, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _t:_internal.golangdotorg.x.text.transform.Transform_t_removef.T_removeF = _t;
        var _nDst = (0 : go.GoInt), _nSrc = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L507"
        {
            var __tv0 = ((0 : go.GoInt32) : go.GoInt32), __tv1 = (0 : go.GoInt);
var _sz = __tv1, _r = __tv0;
            while (((_src.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L509"
                {
                    _r = (_src[(0 : go.GoInt)] : go.GoInt32);
                    if ((_r < (128 : go.GoInt32) : Bool)) {
                        _sz = (1 : go.GoInt);
                    } else {
                        {
                            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_src);
                            _r = @:tmpset0 __tmp__._0;
                            _sz = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L514"
                        if (_sz == ((1 : go.GoInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L516"
                            if ((!_atEOF && !go._internal.unicode.utf8.Utf8_fullrune.fullRune(_src) : Bool)) {
                                _err = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L518"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L524"
                            if (!_t(_r)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L525"
                                if (((_nDst + (3 : go.GoInt) : go.GoInt) > (_dst.length) : Bool)) {
                                    _err = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L527"
                                    break;
                                };
                                _nDst = (_nDst + ((_dst.__slice__(_nDst) : go.Slice<go.GoUInt8>).__copyTo__((("�" : go.GoString) : go.GoString))) : go.GoInt);
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L531"
                            _nSrc++;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L532"
                            {
                                _src = (_src.__slice__(_sz) : go.Slice<go.GoUInt8>);
                                continue;
                            };
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L536"
                if (!_t(_r)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L537"
                    if (((_nDst + _sz : go.GoInt) > (_dst.length) : Bool)) {
                        _err = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L539"
                        break;
                    };
                    _nDst = (_nDst + ((_dst.__slice__(_nDst) : go.Slice<go.GoUInt8>).__copyTo__((_src.__slice__(0, _sz) : go.Slice<go.GoUInt8>))) : go.GoInt);
                };
_nSrc = (_nSrc + (_sz) : go.GoInt);
                _src = (_src.__slice__(_sz) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L545"
        return { _0 : _nDst, _1 : _nSrc, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function reset( _:_internal.golangdotorg.x.text.transform.Transform_t_removef.T_removeF):Void {
        @:recv var _:_internal.golangdotorg.x.text.transform.Transform_t_removef.T_removeF = _;
    }
}
