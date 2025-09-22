package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
function generateParameters(_params:go.Ref<go._internal.crypto.dsa.Dsa_parameters.Parameters>, _rand:go._internal.io.Io_reader.Reader, _sizes:go._internal.crypto.dsa.Dsa_parametersizes.ParameterSizes):go.Error {
        var _pm1_160:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _g_159:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var generatePrimesBreak = false;
        var _p_152:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _qBytes_149:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var n_148:go.GoInt = (0 : go.GoInt);
        var _e_161:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _one_154:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _pBytes_150:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var l_147:go.GoInt = (0 : go.GoInt);
        var _err_155:go.Error = (null : go.Error);
        var _q_151:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _h_158:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _err_157:go.Error = (null : go.Error);
        var _i_156:go.GoInt = (0 : go.GoInt);
        var _rem_153:go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 6259816i64;
                } else if (__value__ == (6259816i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L72"
                    {
                        final __value__ = _sizes;
                        if (__value__ == ((0 : go._internal.crypto.dsa.Dsa_parametersizes.ParameterSizes))) {
                            _gotoNext = 6259832i64;
                        } else if (__value__ == ((1 : go._internal.crypto.dsa.Dsa_parametersizes.ParameterSizes))) {
                            _gotoNext = 6259870i64;
                        } else if (__value__ == ((2 : go._internal.crypto.dsa.Dsa_parametersizes.ParameterSizes))) {
                            _gotoNext = 6259908i64;
                        } else if (__value__ == ((3 : go._internal.crypto.dsa.Dsa_parametersizes.ParameterSizes))) {
                            _gotoNext = 6259946i64;
                        } else {
                            _gotoNext = 6259984i64;
                        };
                    };
                } else if (__value__ == (6259832i64)) {
                    l_147 = (1024 : go.GoInt);
                    n_148 = (160 : go.GoInt);
                    _gotoNext = 6260056i64;
                } else if (__value__ == (6259870i64)) {
                    l_147 = (2048 : go.GoInt);
                    n_148 = (224 : go.GoInt);
                    _gotoNext = 6260056i64;
                } else if (__value__ == (6259908i64)) {
                    l_147 = (2048 : go.GoInt);
                    n_148 = (256 : go.GoInt);
                    _gotoNext = 6260056i64;
                } else if (__value__ == (6259946i64)) {
                    l_147 = (3072 : go.GoInt);
                    n_148 = (256 : go.GoInt);
                    _gotoNext = 6260056i64;
                } else if (__value__ == (6259984i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L86"
                    return go._internal.errors.Errors_new_.new_(("crypto/dsa: invalid ParameterSizes" : go.GoString));
                    _gotoNext = 6260056i64;
                } else if (__value__ == (6260056i64)) {
                    _qBytes_149 = (new go.Slice<go.GoUInt8>((n_148 / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    _pBytes_150 = (new go.Slice<go.GoUInt8>((l_147 / (8 : go.GoInt) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    _q_151 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    _p_152 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    _rem_153 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    _one_154 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L96"
                    _one_154.setInt64((1i64 : go.GoInt64));
                    _gotoNext = 6260212i64;
                } else if (__value__ == (6260212i64)) {
                    0i64;
                    generatePrimesBreak = false;
                    _gotoNext = 6260229i64;
                } else if (__value__ == (6260229i64)) {
                    //"file:///#L0"
                    if (!generatePrimesBreak) {
                        _gotoNext = 6260233i64;
                    } else {
                        _gotoNext = 6260831i64;
                    };
                } else if (__value__ == (6260233i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L100"
                    {
                        {
                            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _qBytes_149);
                            _err_155 = @:tmpset0 __tmp__._1;
                        };
                        if (_err_155 != null) {
                            _gotoNext = 6260288i64;
                        } else {
                            _gotoNext = 6260311i64;
                        };
                    };
                } else if (__value__ == (6260288i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L101"
                    return _err_155;
                    _gotoNext = 6260311i64;
                } else if (__value__ == (6260311i64)) {
                    _qBytes_149[((_qBytes_149.length) - (1 : go.GoInt) : go.GoInt)] = (_qBytes_149[((_qBytes_149.length) - (1 : go.GoInt) : go.GoInt)] | ((1 : go.GoUInt8)) : go.GoUInt8);
                    _qBytes_149[(0 : go.GoInt)] = (_qBytes_149[(0 : go.GoInt)] | ((128 : go.GoUInt8)) : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L106"
                    _q_151.setBytes(_qBytes_149);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L108"
                    if (!_q_151.probablyPrime((64 : go.GoInt))) {
                        _gotoNext = 6260414i64;
                    } else {
                        _gotoNext = 6260435i64;
                    };
                } else if (__value__ == (6260414i64)) {
                    0i64;
                    _gotoNext = 6260229i64;
                } else if (__value__ == (6260434i64)) {
                    _i_156 = (0 : go.GoInt);
                    _gotoNext = 6260435i64;
                } else if (__value__ == (6260435i64)) {
                    _gotoNext = 6260434i64;
                    //"file:///#L0"
                    if ((_i_156 < ((4 : go.GoInt) * l_147 : go.GoInt) : Bool)) {
                        _gotoNext = 6260460i64;
                    } else {
                        _gotoNext = 6260229i64;
                    };
                } else if (__value__ == (6260460i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L113"
                    {
                        {
                            var __tmp__ = go._internal.io.Io_readfull.readFull(_rand, _pBytes_150);
                            _err_157 = @:tmpset0 __tmp__._1;
                        };
                        if (_err_157 != null) {
                            _gotoNext = 6260516i64;
                        } else {
                            _gotoNext = 6260542i64;
                        };
                    };
                } else if (__value__ == (6260516i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L114"
                    return _err_157;
                    _gotoNext = 6260542i64;
                } else if (__value__ == (6260542i64)) {
                    _pBytes_150[((_pBytes_150.length) - (1 : go.GoInt) : go.GoInt)] = (_pBytes_150[((_pBytes_150.length) - (1 : go.GoInt) : go.GoInt)] | ((1 : go.GoUInt8)) : go.GoUInt8);
                    _pBytes_150[(0 : go.GoInt)] = (_pBytes_150[(0 : go.GoInt)] | ((128 : go.GoUInt8)) : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L120"
                    _p_152.setBytes(_pBytes_150);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L121"
                    _rem_153.mod(_p_152, _q_151);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L122"
                    _rem_153.sub(_rem_153, _one_154);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L123"
                    _p_152.sub(_p_152, _rem_153);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L124"
                    if ((_p_152.bitLen() < l_147 : Bool)) {
                        _gotoNext = 6260689i64;
                    } else {
                        _gotoNext = 6260713i64;
                    };
                } else if (__value__ == (6260689i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L112"
                    _i_156++;
                    _gotoNext = 6260435i64;
                } else if (__value__ == (6260713i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L128"
                    if (!_p_152.probablyPrime((64 : go.GoInt))) {
                        _gotoNext = 6260745i64;
                    } else {
                        _gotoNext = 6260769i64;
                    };
                } else if (__value__ == (6260745i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L112"
                    _i_156++;
                    _gotoNext = 6260435i64;
                } else if (__value__ == (6260769i64)) {
                    (@:checkr _params ?? throw "null pointer dereference").p = _p_152;
                    (@:checkr _params ?? throw "null pointer dereference").q = _q_151;
                    generatePrimesBreak = true;
                    _gotoNext = 6260229i64;
                } else if (__value__ == (6260831i64)) {
                    _h_158 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L139"
                    _h_158.setInt64((2i64 : go.GoInt64));
                    _g_159 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
                    _pm1_160 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).sub(_p_152, _one_154);
                    _e_161 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).div(_pm1_160, _q_151);
                    0i64;
                    _gotoNext = 6260950i64;
                } else if (__value__ == (6260950i64)) {
                    //"file:///#L0"
                    if (true) {
                        _gotoNext = 6260954i64;
                    } else {
                        _gotoNext = 6261061i64;
                    };
                } else if (__value__ == (6260954i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L146"
                    _g_159.exp(_h_158, _e_161, _p_152);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L147"
                    if (_g_159.cmp(_one_154) == ((0 : go.GoInt))) {
                        _gotoNext = 6260994i64;
                    } else {
                        _gotoNext = 6261032i64;
                    };
                } else if (__value__ == (6260994i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L148"
                    _h_158.add(_h_158, _one_154);
                    0i64;
                    _gotoNext = 6260950i64;
                } else if (__value__ == (6261032i64)) {
                    (@:checkr _params ?? throw "null pointer dereference").g = _g_159;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/dsa/dsa.go#L153"
                    return (null : go.Error);
                    _gotoNext = 6260950i64;
                } else if (__value__ == (6261061i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
