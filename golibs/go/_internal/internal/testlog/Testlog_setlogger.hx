package go._internal.internal.testlog;
function setLogger(_impl:go._internal.internal.testlog.Testlog_interface.Interface):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L34"
        if (({
            final value = go._internal.internal.testlog.Testlog__logger._logger.load();
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L35"
            throw new go.AnyInterface(("testlog: SetLogger must be called only once" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L37"
        go._internal.internal.testlog.Testlog__logger._logger.store(({
            final __t__ = (go.Go.setRef(_impl, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldottestlogdottestlog_interfacedotinterface.__type__godot_internaldotinternaldottestlogdotTestlog_interfacedotInterface })) : go.Ref<go._internal.internal.testlog.Testlog_interface.Interface>);
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldottestlogdottestlog_interfacedotinterface.__type__godot_internaldotinternaldottestlogdotTestlog_interfacedotInterface }))).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }));
    }
