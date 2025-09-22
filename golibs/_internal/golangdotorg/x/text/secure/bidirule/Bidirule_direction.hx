package _internal.golangdotorg.x.text.secure.bidirule;
import go._internal.errors.Errors;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
import _internal.golangdotorg.x.text.transform.Transform;
function direction(_b:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L136"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_b.length) : Bool)) {
                var __tmp__ = _internal.golangdotorg.x.text.unicode.bidi.Bidi_lookup.lookup((_b.__slice__(_i) : go.Slice<go.GoUInt8>)), _e:_internal.golangdotorg.x.text.unicode.bidi.Bidi_properties.Properties = __tmp__._0, _sz:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L138"
                if (_sz == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L139"
                    _i++;
                };
                var _c = (_e.class_() : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L142"
                if (((_c == ((1u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) || _c == ((13u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool) || (_c == (5u32 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_class_.Class_)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L143"
                    return (1 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
                };
                _i = (_i + (_sz) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/secure/bidirule/bidirule.go#L147"
        return (0 : _internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction);
    }
