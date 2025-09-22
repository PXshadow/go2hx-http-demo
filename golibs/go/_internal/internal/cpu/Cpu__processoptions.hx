package go._internal.internal.cpu;
function _processOptions(_env:go.GoString):Void {
        var _i_18:go.GoInt = (0 : go.GoInt);
        var _i_17:go.GoInt = (0 : go.GoInt);
        var _field_12:go.GoString = ("" : go.GoString);
        var _fieldBreak = false;
        var _o_20:go._internal.internal.cpu.Cpu_t_option.T_option = ({} : go._internal.internal.cpu.Cpu_t_option.T_option);
        var _enable_16:Bool = false;
        var _value_15:go.GoString = ("" : go.GoString);
        var _key_14:go.GoString = ("" : go.GoString);
        var _i_13:go.GoInt = (0 : go.GoInt);
        var _iterator_113617_19:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _gotoNext = 112642i64;
                } else if (__value__ == (112642i64)) {
                    0i64;
                    _fieldBreak = false;
                    _gotoNext = 112650i64;
                } else if (__value__ == (112650i64)) {
                    //"file:///#L0"
                    if (!_fieldBreak && (_env != (go.Go.str() : go.GoString))) {
                        _gotoNext = 112664i64;
                    } else {
                        _gotoNext = 113605i64;
                    };
                } else if (__value__ == (112664i64)) {
                    _field_12 = (go.Go.str() : go.GoString)?.__copy__();
                    _i_13 = go._internal.internal.cpu.Cpu__indexbyte._indexByte(_env?.__copy__(), (44 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L154"
                    if ((_i_13 < (0 : go.GoInt) : Bool)) {
                        _gotoNext = 112718i64;
                    } else {
                        _gotoNext = 112753i64;
                    };
                } else if (__value__ == (112718i64)) {
                    {
                        final __tmp__0 = _env?.__copy__();
                        final __tmp__1 = (go.Go.str() : go.GoString)?.__copy__();
                        _field_12 = @:binopAssign __tmp__0;
                        _env = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 112796i64;
                } else if (__value__ == (112753i64)) {
                    _gotoNext = 112753i64;
                    {
                        final __tmp__0 = (_env.__slice__(0, _i_13) : go.GoString)?.__copy__();
                        final __tmp__1 = (_env.__slice__((_i_13 + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                        _field_12 = @:binopAssign __tmp__0;
                        _env = @:binopAssign __tmp__1;
                    };
                    0i64;
                    _gotoNext = 112796i64;
                } else if (__value__ == (112796i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L159"
                    if ((((_field_12.length) < (4 : go.GoInt) : Bool) || ((_field_12.__slice__(0, (4 : go.GoInt)) : go.GoString) != ("cpu." : go.GoString)) : Bool)) {
                        _gotoNext = 112837i64;
                    } else {
                        _gotoNext = 112857i64;
                    };
                } else if (__value__ == (112837i64)) {
                    0i64;
                    _gotoNext = 112650i64;
                } else if (__value__ == (112857i64)) {
                    _i_13 = go._internal.internal.cpu.Cpu__indexbyte._indexByte(_field_12?.__copy__(), (61 : go.GoUInt8));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L163"
                    if ((_i_13 < (0 : go.GoInt) : Bool)) {
                        _gotoNext = 112894i64;
                    } else {
                        _gotoNext = 112976i64;
                    };
                } else if (__value__ == (112894i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L164"
                    go.Go.print(("GODEBUG: no value specified for \"" : go.GoString), _field_12, ("\"\n" : go.GoString));
                    0i64;
                    _gotoNext = 112650i64;
                } else if (__value__ == (112976i64)) {
                    {
                        final __tmp__0 = (_field_12.__slice__((4 : go.GoInt), _i_13) : go.GoString)?.__copy__();
                        final __tmp__1 = (_field_12.__slice__((_i_13 + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                        _key_14 = @:binopAssign __tmp__0;
                        _value_15 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 113056i64;
                } else if (__value__ == (113056i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L170"
                    {
                        final __value__ = _value_15;
                        if (__value__ == (("on" : go.GoString))) {
                            _gotoNext = 113073i64;
                        } else if (__value__ == (("off" : go.GoString))) {
                            _gotoNext = 113103i64;
                        } else {
                            _gotoNext = 113135i64;
                        };
                    };
                } else if (__value__ == (113073i64)) {
                    _enable_16 = true;
                    _gotoNext = 113257i64;
                } else if (__value__ == (113103i64)) {
                    _enable_16 = false;
                    _gotoNext = 113257i64;
                } else if (__value__ == (113135i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L176"
                    go.Go.print(("GODEBUG: value \"" : go.GoString), _value_15, ("\" not supported for cpu option \"" : go.GoString), _key_14, ("\"\n" : go.GoString));
                    _gotoNext = 112650i64;
                } else if (__value__ == (113257i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L180"
                    if (_key_14 == (("all" : go.GoString))) {
                        _gotoNext = 113273i64;
                    } else {
                        _gotoNext = 113396i64;
                    };
                } else if (__value__ == (113273i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L181"
                    if ((0i64 : go.GoInt) < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113368i64;
                    } else {
                        _gotoNext = 113374i64;
                    };
                } else if (__value__ == (113301i64)) {
                    go._internal.internal.cpu.Cpu__options._options[(_i_17 : go.GoInt)].specified = true;
                    go._internal.internal.cpu.Cpu__options._options[(_i_17 : go.GoInt)].enable = _enable_16;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L181"
                    _i_17++;
                    _gotoNext = 113369i64;
                } else if (__value__ == (113368i64)) {
                    _gotoNext = 113368i64;
                    _i_17 = 0i64;
                    _gotoNext = 113369i64;
                } else if (__value__ == (113369i64)) {
                    //"file:///#L0"
                    if (_i_17 < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113301i64;
                    } else {
                        _gotoNext = 113374i64;
                    };
                } else if (__value__ == (113374i64)) {
                    _gotoNext = 112650i64;
                } else if (__value__ == (113396i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L188"
                    if ((0i64 : go.GoInt) < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113540i64;
                    } else {
                        _gotoNext = 113546i64;
                    };
                } else if (__value__ == (113400i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L188"
                    _i_18++;
                    _gotoNext = 113541i64;
                } else if (__value__ == (113419i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L189"
                    if (go._internal.internal.cpu.Cpu__options._options[(_i_18 : go.GoInt)].name == (_key_14)) {
                        _gotoNext = 113450i64;
                    } else {
                        _gotoNext = 113400i64;
                    };
                } else if (__value__ == (113450i64)) {
                    go._internal.internal.cpu.Cpu__options._options[(_i_18 : go.GoInt)].specified = true;
                    go._internal.internal.cpu.Cpu__options._options[(_i_18 : go.GoInt)].enable = _enable_16;
                    _gotoNext = 112650i64;
                } else if (__value__ == (113540i64)) {
                    _gotoNext = 113540i64;
                    _i_18 = 0i64;
                    _gotoNext = 113541i64;
                } else if (__value__ == (113541i64)) {
                    //"file:///#L0"
                    if (_i_18 < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113419i64;
                    } else {
                        _gotoNext = 113546i64;
                    };
                } else if (__value__ == (113546i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L196"
                    go.Go.print(("GODEBUG: unknown cpu feature \"" : go.GoString), _key_14, ("\"\n" : go.GoString));
                    _gotoNext = 112650i64;
                } else if (__value__ == (113605i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L199"
                    if ((0i64 : go.GoInt) < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113818i64;
                    } else {
                        _gotoNext = 113821i64;
                    };
                } else if (__value__ == (113631i64)) {
                    _o_20 = go._internal.internal.cpu.Cpu__options._options[(_iterator_113617_19 : go.GoInt)];
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L200"
                    if (!_o_20.specified) {
                        _gotoNext = 113651i64;
                    } else {
                        _gotoNext = 113672i64;
                    };
                } else if (__value__ == (113651i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L199"
                    _iterator_113617_19++;
                    _gotoNext = 113819i64;
                } else if (__value__ == (113672i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L204"
                    if ((_o_20.enable && !_o_20.feature.value : Bool)) {
                        _gotoNext = 113699i64;
                    } else {
                        _gotoNext = 113796i64;
                    };
                } else if (__value__ == (113699i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L205"
                    go.Go.print(("GODEBUG: can not enable \"" : go.GoString), _o_20.name, ("\", missing CPU support\n" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L199"
                    _iterator_113617_19++;
                    _gotoNext = 113819i64;
                } else if (__value__ == (113796i64)) {
                    _o_20.feature.value = _o_20.enable;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/cpu/cpu.go#L199"
                    _iterator_113617_19++;
                    _gotoNext = 113819i64;
                } else if (__value__ == (113818i64)) {
                    _gotoNext = 113818i64;
                    {
                        final __tmp__0 = 0i64;
                        final __tmp__1 = go._internal.internal.cpu.Cpu__options._options[(0i64 : go.GoInt)];
                        _iterator_113617_19 = @:binopAssign __tmp__0;
                        _o_20 = @:binopAssign __tmp__1;
                    };
                    _gotoNext = 113819i64;
                } else if (__value__ == (113819i64)) {
                    //"file:///#L0"
                    if (_iterator_113617_19 < (go._internal.internal.cpu.Cpu__options._options.length)) {
                        _gotoNext = 113631i64;
                    } else {
                        _gotoNext = 113821i64;
                    };
                } else if (__value__ == (113821i64)) {
                    _gotoNext = -1i64;
                };
            };
        };
    }
