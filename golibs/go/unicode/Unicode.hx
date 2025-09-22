package go.unicode;
/**
    
    
    * Maximum valid Unicode code point.
**/
var maxRune : go.GoInt32 = 1114111i64;
/**
    
    
    * Represents invalid code points.
**/
var replacementChar : go.GoInt32 = 65533i64;
/**
    
    
    * maximum ASCII value.
**/
var maxASCII : go.GoInt32 = 127i64;
/**
    
    
    * maximum Latin-1 value.
**/
var maxLatin1 : go.GoInt32 = 255i64;
/**
    * Indices into the Delta arrays inside CaseRanges for case mapping.
    
    
**/
var upperCase : go.GoUInt64 = 0i64;
/**
    * Indices into the Delta arrays inside CaseRanges for case mapping.
    
    
**/
var lowerCase : go.GoUInt64 = 1i64;
/**
    * Indices into the Delta arrays inside CaseRanges for case mapping.
    
    
**/
var titleCase : go.GoUInt64 = 2i64;
/**
    * Indices into the Delta arrays inside CaseRanges for case mapping.
    
    
**/
var maxCase : go.GoUInt64 = 3i64;
/**
    * If the Delta field of a CaseRange is UpperLower, it means
    * this CaseRange represents a sequence of the form (say)
    * Upper Lower Upper Lower.
    
    * (Cannot be a valid delta.)
**/
var upperLower : go.GoInt32 = 1114112i64;
/**
    * Version is the Unicode edition from which the tables are derived.
    
    
**/
var version : go.GoString = ("15.0.0" : go.GoString);
/**
    
    
    
**/
var turkishCase(get, set) : SpecialCase;
private function get_turkishCase():SpecialCase return go._internal.unicode.Unicode_turkishcase.turkishCase;
private function set_turkishCase(v:SpecialCase):go._internal.unicode.Unicode_specialcase.SpecialCase {
    go._internal.unicode.Unicode_turkishcase.turkishCase = v;
    return v;
}
/**
    
    
    
**/
var azeriCase(get, set) : SpecialCase;
private function get_azeriCase():SpecialCase return go._internal.unicode.Unicode_azericase.azeriCase;
private function set_azeriCase(v:SpecialCase):go._internal.unicode.Unicode_specialcase.SpecialCase {
    go._internal.unicode.Unicode_azericase.azeriCase = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cc is the set of Unicode characters in category Cc (Other, control).
**/
var cc(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cc():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cc.cc;
private function set_cc(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cc.cc = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cf is the set of Unicode characters in category Cf (Other, format).
**/
var cf(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cf():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cf.cf;
private function set_cf(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cf.cf = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Co is the set of Unicode characters in category Co (Other, private use).
**/
var co(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_co():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_co.co;
private function set_co(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_co.co = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cs is the set of Unicode characters in category Cs (Other, surrogate).
**/
var cs(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cs():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cs.cs;
private function set_cs(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cs.cs = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Digit is the set of Unicode characters with the "decimal digit" property.
**/
var digit(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_digit():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_digit.digit;
private function set_digit(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_digit.digit = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nd is the set of Unicode characters in category Nd (Number, decimal digit).
**/
var nd(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nd():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nd.nd;
private function set_nd(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nd.nd = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Letter/L is the set of Unicode letters, category L.
**/
var letter(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_letter():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_letter.letter;
private function set_letter(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_letter.letter = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var l(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_l():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_l.l;
private function set_l(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_l.l = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lm is the set of Unicode characters in category Lm (Letter, modifier).
**/
var lm(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lm():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lm.lm;
private function set_lm(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lm.lm = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lo is the set of Unicode characters in category Lo (Letter, other).
**/
var lo(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lo():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lo.lo;
private function set_lo(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lo.lo = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lower is the set of Unicode lower case letters.
**/
var lower(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lower():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lower.lower;
private function set_lower(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lower.lower = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ll is the set of Unicode characters in category Ll (Letter, lowercase).
**/
var ll(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ll():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ll.ll;
private function set_ll(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ll.ll = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mark/M is the set of Unicode mark characters, category M.
**/
var mark(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mark():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mark.mark;
private function set_mark(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mark.mark = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var m(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_m():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_m.m;
private function set_m(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_m.m = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mc is the set of Unicode characters in category Mc (Mark, spacing combining).
**/
var mc(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mc():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mc.mc;
private function set_mc(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mc.mc = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Me is the set of Unicode characters in category Me (Mark, enclosing).
**/
var me(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_me():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_me.me;
private function set_me(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_me.me = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mn is the set of Unicode characters in category Mn (Mark, nonspacing).
**/
var mn(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mn():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mn.mn;
private function set_mn(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mn.mn = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nl is the set of Unicode characters in category Nl (Number, letter).
**/
var nl(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nl():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nl.nl;
private function set_nl(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nl.nl = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * No is the set of Unicode characters in category No (Number, other).
**/
var no(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_no():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_no.no;
private function set_no(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_no.no = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Number/N is the set of Unicode number characters, category N.
**/
var number(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_number():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_number.number;
private function set_number(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_number.number = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var n(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_n():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_n.n;
private function set_n(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_n.n = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other/C is the set of Unicode control and special characters, category C.
**/
var other(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other.other;
private function set_other(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other.other = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var c(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_c():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_c.c;
private function set_c(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_c.c = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pc is the set of Unicode characters in category Pc (Punctuation, connector).
**/
var pc(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pc():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pc.pc;
private function set_pc(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pc.pc = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pd is the set of Unicode characters in category Pd (Punctuation, dash).
**/
var pd(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pd():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pd.pd;
private function set_pd(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pd.pd = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pe is the set of Unicode characters in category Pe (Punctuation, close).
**/
var pe(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pe():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pe.pe;
private function set_pe(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pe.pe = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pf is the set of Unicode characters in category Pf (Punctuation, final quote).
**/
var pf(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pf():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pf.pf;
private function set_pf(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pf.pf = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pi is the set of Unicode characters in category Pi (Punctuation, initial quote).
**/
var pi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pi.pi;
private function set_pi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pi.pi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Po is the set of Unicode characters in category Po (Punctuation, other).
**/
var po(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_po():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_po.po;
private function set_po(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_po.po = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ps is the set of Unicode characters in category Ps (Punctuation, open).
**/
var ps(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ps():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ps.ps;
private function set_ps(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ps.ps = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Punct/P is the set of Unicode punctuation characters, category P.
**/
var punct(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_punct():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_punct.punct;
private function set_punct(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_punct.punct = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var p(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_p():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_p.p;
private function set_p(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_p.p = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sc is the set of Unicode characters in category Sc (Symbol, currency).
**/
var sc(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sc():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sc.sc;
private function set_sc(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sc.sc = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sk is the set of Unicode characters in category Sk (Symbol, modifier).
**/
var sk(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sk():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sk.sk;
private function set_sk(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sk.sk = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sm is the set of Unicode characters in category Sm (Symbol, math).
**/
var sm(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sm():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sm.sm;
private function set_sm(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sm.sm = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * So is the set of Unicode characters in category So (Symbol, other).
**/
var so(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_so():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_so.so;
private function set_so(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_so.so = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Space/Z is the set of Unicode space characters, category Z.
**/
var space(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_space():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_space.space;
private function set_space(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_space.space = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var z(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_z():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_z.z;
private function set_z(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_z.z = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Symbol/S is the set of Unicode symbol characters, category S.
**/
var symbol(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_symbol():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_symbol.symbol;
private function set_symbol(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_symbol.symbol = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    
**/
var s(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_s():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_s.s;
private function set_s(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_s.s = v;
    return v;
}
/**
    * PrintRanges defines the set of printable characters according to Go.
    * ASCII space, U+0020, is handled separately.
    
    
**/
var printRanges(get, set) : go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_printRanges():go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_printranges.printRanges;
private function set_printRanges(v:go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_printranges.printRanges = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Title is the set of Unicode title case letters.
**/
var title(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_title():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_title.title;
private function set_title(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_title.title = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lt is the set of Unicode characters in category Lt (Letter, titlecase).
**/
var lt(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lt():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lt.lt;
private function set_lt(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lt.lt = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Upper is the set of Unicode upper case letters.
**/
var upper(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_upper():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_upper.upper;
private function set_upper(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_upper.upper = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lu is the set of Unicode characters in category Lu (Letter, uppercase).
**/
var lu(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lu():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lu.lu;
private function set_lu(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lu.lu = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Zl is the set of Unicode characters in category Zl (Separator, line).
**/
var zl(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_zl():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_zl.zl;
private function set_zl(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_zl.zl = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Zp is the set of Unicode characters in category Zp (Separator, paragraph).
**/
var zp(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_zp():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_zp.zp;
private function set_zp(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_zp.zp = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Zs is the set of Unicode characters in category Zs (Separator, space).
**/
var zs(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_zs():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_zs.zs;
private function set_zs(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_zs.zs = v;
    return v;
}
/**
    * GraphicRanges defines the set of graphic characters according to Unicode.
    
    
**/
var graphicRanges(get, set) : go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_graphicRanges():go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_graphicranges.graphicRanges;
private function set_graphicRanges(v:go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_graphicranges.graphicRanges = v;
    return v;
}
/**
    * Categories is the set of Unicode category tables.
    
    
**/
var categories(get, set) : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_categories():go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_categories.categories;
private function set_categories(v:go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_categories.categories = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Adlam is the set of Unicode characters in script Adlam.
**/
var adlam(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_adlam():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_adlam.adlam;
private function set_adlam(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_adlam.adlam = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ahom is the set of Unicode characters in script Ahom.
**/
var ahom(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ahom():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ahom.ahom;
private function set_ahom(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ahom.ahom = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Anatolian_Hieroglyphs is the set of Unicode characters in script Anatolian_Hieroglyphs.
**/
var anatolian_Hieroglyphs(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_anatolian_Hieroglyphs():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_anatolian_hieroglyphs.anatolian_Hieroglyphs;
private function set_anatolian_Hieroglyphs(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_anatolian_hieroglyphs.anatolian_Hieroglyphs = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Arabic is the set of Unicode characters in script Arabic.
**/
var arabic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_arabic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_arabic.arabic;
private function set_arabic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_arabic.arabic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Armenian is the set of Unicode characters in script Armenian.
**/
var armenian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_armenian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_armenian.armenian;
private function set_armenian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_armenian.armenian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Avestan is the set of Unicode characters in script Avestan.
**/
var avestan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_avestan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_avestan.avestan;
private function set_avestan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_avestan.avestan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Balinese is the set of Unicode characters in script Balinese.
**/
var balinese(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_balinese():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_balinese.balinese;
private function set_balinese(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_balinese.balinese = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bamum is the set of Unicode characters in script Bamum.
**/
var bamum(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bamum():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bamum.bamum;
private function set_bamum(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bamum.bamum = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bassa_Vah is the set of Unicode characters in script Bassa_Vah.
**/
var bassa_Vah(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bassa_Vah():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bassa_vah.bassa_Vah;
private function set_bassa_Vah(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bassa_vah.bassa_Vah = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Batak is the set of Unicode characters in script Batak.
**/
var batak(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_batak():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_batak.batak;
private function set_batak(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_batak.batak = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bengali is the set of Unicode characters in script Bengali.
**/
var bengali(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bengali():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bengali.bengali;
private function set_bengali(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bengali.bengali = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bhaiksuki is the set of Unicode characters in script Bhaiksuki.
**/
var bhaiksuki(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bhaiksuki():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bhaiksuki.bhaiksuki;
private function set_bhaiksuki(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bhaiksuki.bhaiksuki = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bopomofo is the set of Unicode characters in script Bopomofo.
**/
var bopomofo(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bopomofo():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bopomofo.bopomofo;
private function set_bopomofo(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bopomofo.bopomofo = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Brahmi is the set of Unicode characters in script Brahmi.
**/
var brahmi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_brahmi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_brahmi.brahmi;
private function set_brahmi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_brahmi.brahmi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Braille is the set of Unicode characters in script Braille.
**/
var braille(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_braille():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_braille.braille;
private function set_braille(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_braille.braille = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Buginese is the set of Unicode characters in script Buginese.
**/
var buginese(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_buginese():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_buginese.buginese;
private function set_buginese(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_buginese.buginese = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Buhid is the set of Unicode characters in script Buhid.
**/
var buhid(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_buhid():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_buhid.buhid;
private function set_buhid(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_buhid.buhid = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Canadian_Aboriginal is the set of Unicode characters in script Canadian_Aboriginal.
**/
var canadian_Aboriginal(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_canadian_Aboriginal():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_canadian_aboriginal.canadian_Aboriginal;
private function set_canadian_Aboriginal(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_canadian_aboriginal.canadian_Aboriginal = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Carian is the set of Unicode characters in script Carian.
**/
var carian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_carian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_carian.carian;
private function set_carian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_carian.carian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Caucasian_Albanian is the set of Unicode characters in script Caucasian_Albanian.
**/
var caucasian_Albanian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_caucasian_Albanian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_caucasian_albanian.caucasian_Albanian;
private function set_caucasian_Albanian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_caucasian_albanian.caucasian_Albanian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Chakma is the set of Unicode characters in script Chakma.
**/
var chakma(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_chakma():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_chakma.chakma;
private function set_chakma(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_chakma.chakma = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cham is the set of Unicode characters in script Cham.
**/
var cham(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cham():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cham.cham;
private function set_cham(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cham.cham = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cherokee is the set of Unicode characters in script Cherokee.
**/
var cherokee(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cherokee():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cherokee.cherokee;
private function set_cherokee(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cherokee.cherokee = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Chorasmian is the set of Unicode characters in script Chorasmian.
**/
var chorasmian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_chorasmian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_chorasmian.chorasmian;
private function set_chorasmian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_chorasmian.chorasmian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Common is the set of Unicode characters in script Common.
**/
var common(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_common():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_common.common;
private function set_common(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_common.common = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Coptic is the set of Unicode characters in script Coptic.
**/
var coptic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_coptic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_coptic.coptic;
private function set_coptic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_coptic.coptic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cuneiform is the set of Unicode characters in script Cuneiform.
**/
var cuneiform(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cuneiform():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cuneiform.cuneiform;
private function set_cuneiform(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cuneiform.cuneiform = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cypriot is the set of Unicode characters in script Cypriot.
**/
var cypriot(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cypriot():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cypriot.cypriot;
private function set_cypriot(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cypriot.cypriot = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cypro_Minoan is the set of Unicode characters in script Cypro_Minoan.
**/
var cypro_Minoan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cypro_Minoan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cypro_minoan.cypro_Minoan;
private function set_cypro_Minoan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cypro_minoan.cypro_Minoan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Cyrillic is the set of Unicode characters in script Cyrillic.
**/
var cyrillic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_cyrillic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_cyrillic.cyrillic;
private function set_cyrillic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_cyrillic.cyrillic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Deseret is the set of Unicode characters in script Deseret.
**/
var deseret(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_deseret():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_deseret.deseret;
private function set_deseret(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_deseret.deseret = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Devanagari is the set of Unicode characters in script Devanagari.
**/
var devanagari(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_devanagari():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_devanagari.devanagari;
private function set_devanagari(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_devanagari.devanagari = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Dives_Akuru is the set of Unicode characters in script Dives_Akuru.
**/
var dives_Akuru(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_dives_Akuru():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_dives_akuru.dives_Akuru;
private function set_dives_Akuru(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_dives_akuru.dives_Akuru = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Dogra is the set of Unicode characters in script Dogra.
**/
var dogra(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_dogra():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_dogra.dogra;
private function set_dogra(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_dogra.dogra = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Duployan is the set of Unicode characters in script Duployan.
**/
var duployan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_duployan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_duployan.duployan;
private function set_duployan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_duployan.duployan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Egyptian_Hieroglyphs is the set of Unicode characters in script Egyptian_Hieroglyphs.
**/
var egyptian_Hieroglyphs(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_egyptian_Hieroglyphs():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_egyptian_hieroglyphs.egyptian_Hieroglyphs;
private function set_egyptian_Hieroglyphs(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_egyptian_hieroglyphs.egyptian_Hieroglyphs = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Elbasan is the set of Unicode characters in script Elbasan.
**/
var elbasan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_elbasan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_elbasan.elbasan;
private function set_elbasan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_elbasan.elbasan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Elymaic is the set of Unicode characters in script Elymaic.
**/
var elymaic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_elymaic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_elymaic.elymaic;
private function set_elymaic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_elymaic.elymaic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ethiopic is the set of Unicode characters in script Ethiopic.
**/
var ethiopic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ethiopic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ethiopic.ethiopic;
private function set_ethiopic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ethiopic.ethiopic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Georgian is the set of Unicode characters in script Georgian.
**/
var georgian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_georgian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_georgian.georgian;
private function set_georgian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_georgian.georgian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Glagolitic is the set of Unicode characters in script Glagolitic.
**/
var glagolitic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_glagolitic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_glagolitic.glagolitic;
private function set_glagolitic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_glagolitic.glagolitic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Gothic is the set of Unicode characters in script Gothic.
**/
var gothic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_gothic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_gothic.gothic;
private function set_gothic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_gothic.gothic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Grantha is the set of Unicode characters in script Grantha.
**/
var grantha(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_grantha():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_grantha.grantha;
private function set_grantha(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_grantha.grantha = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Greek is the set of Unicode characters in script Greek.
**/
var greek(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_greek():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_greek.greek;
private function set_greek(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_greek.greek = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Gujarati is the set of Unicode characters in script Gujarati.
**/
var gujarati(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_gujarati():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_gujarati.gujarati;
private function set_gujarati(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_gujarati.gujarati = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Gunjala_Gondi is the set of Unicode characters in script Gunjala_Gondi.
**/
var gunjala_Gondi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_gunjala_Gondi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_gunjala_gondi.gunjala_Gondi;
private function set_gunjala_Gondi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_gunjala_gondi.gunjala_Gondi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Gurmukhi is the set of Unicode characters in script Gurmukhi.
**/
var gurmukhi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_gurmukhi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_gurmukhi.gurmukhi;
private function set_gurmukhi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_gurmukhi.gurmukhi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Han is the set of Unicode characters in script Han.
**/
var han(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_han():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_han.han;
private function set_han(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_han.han = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hangul is the set of Unicode characters in script Hangul.
**/
var hangul(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hangul():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hangul.hangul;
private function set_hangul(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hangul.hangul = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hanifi_Rohingya is the set of Unicode characters in script Hanifi_Rohingya.
**/
var hanifi_Rohingya(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hanifi_Rohingya():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hanifi_rohingya.hanifi_Rohingya;
private function set_hanifi_Rohingya(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hanifi_rohingya.hanifi_Rohingya = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hanunoo is the set of Unicode characters in script Hanunoo.
**/
var hanunoo(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hanunoo():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hanunoo.hanunoo;
private function set_hanunoo(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hanunoo.hanunoo = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hatran is the set of Unicode characters in script Hatran.
**/
var hatran(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hatran():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hatran.hatran;
private function set_hatran(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hatran.hatran = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hebrew is the set of Unicode characters in script Hebrew.
**/
var hebrew(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hebrew():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hebrew.hebrew;
private function set_hebrew(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hebrew.hebrew = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hiragana is the set of Unicode characters in script Hiragana.
**/
var hiragana(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hiragana():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hiragana.hiragana;
private function set_hiragana(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hiragana.hiragana = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Imperial_Aramaic is the set of Unicode characters in script Imperial_Aramaic.
**/
var imperial_Aramaic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_imperial_Aramaic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_imperial_aramaic.imperial_Aramaic;
private function set_imperial_Aramaic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_imperial_aramaic.imperial_Aramaic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Inherited is the set of Unicode characters in script Inherited.
**/
var inherited(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_inherited():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_inherited.inherited;
private function set_inherited(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_inherited.inherited = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Inscriptional_Pahlavi is the set of Unicode characters in script Inscriptional_Pahlavi.
**/
var inscriptional_Pahlavi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_inscriptional_Pahlavi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_inscriptional_pahlavi.inscriptional_Pahlavi;
private function set_inscriptional_Pahlavi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_inscriptional_pahlavi.inscriptional_Pahlavi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Inscriptional_Parthian is the set of Unicode characters in script Inscriptional_Parthian.
**/
var inscriptional_Parthian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_inscriptional_Parthian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_inscriptional_parthian.inscriptional_Parthian;
private function set_inscriptional_Parthian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_inscriptional_parthian.inscriptional_Parthian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Javanese is the set of Unicode characters in script Javanese.
**/
var javanese(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_javanese():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_javanese.javanese;
private function set_javanese(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_javanese.javanese = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Kaithi is the set of Unicode characters in script Kaithi.
**/
var kaithi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_kaithi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_kaithi.kaithi;
private function set_kaithi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_kaithi.kaithi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Kannada is the set of Unicode characters in script Kannada.
**/
var kannada(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_kannada():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_kannada.kannada;
private function set_kannada(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_kannada.kannada = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Katakana is the set of Unicode characters in script Katakana.
**/
var katakana(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_katakana():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_katakana.katakana;
private function set_katakana(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_katakana.katakana = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Kawi is the set of Unicode characters in script Kawi.
**/
var kawi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_kawi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_kawi.kawi;
private function set_kawi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_kawi.kawi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Kayah_Li is the set of Unicode characters in script Kayah_Li.
**/
var kayah_Li(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_kayah_Li():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_kayah_li.kayah_Li;
private function set_kayah_Li(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_kayah_li.kayah_Li = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Kharoshthi is the set of Unicode characters in script Kharoshthi.
**/
var kharoshthi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_kharoshthi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_kharoshthi.kharoshthi;
private function set_kharoshthi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_kharoshthi.kharoshthi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Khitan_Small_Script is the set of Unicode characters in script Khitan_Small_Script.
**/
var khitan_Small_Script(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_khitan_Small_Script():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_khitan_small_script.khitan_Small_Script;
private function set_khitan_Small_Script(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_khitan_small_script.khitan_Small_Script = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Khmer is the set of Unicode characters in script Khmer.
**/
var khmer(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_khmer():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_khmer.khmer;
private function set_khmer(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_khmer.khmer = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Khojki is the set of Unicode characters in script Khojki.
**/
var khojki(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_khojki():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_khojki.khojki;
private function set_khojki(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_khojki.khojki = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Khudawadi is the set of Unicode characters in script Khudawadi.
**/
var khudawadi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_khudawadi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_khudawadi.khudawadi;
private function set_khudawadi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_khudawadi.khudawadi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lao is the set of Unicode characters in script Lao.
**/
var lao(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lao():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lao.lao;
private function set_lao(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lao.lao = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Latin is the set of Unicode characters in script Latin.
**/
var latin(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_latin():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_latin.latin;
private function set_latin(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_latin.latin = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lepcha is the set of Unicode characters in script Lepcha.
**/
var lepcha(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lepcha():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lepcha.lepcha;
private function set_lepcha(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lepcha.lepcha = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Limbu is the set of Unicode characters in script Limbu.
**/
var limbu(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_limbu():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_limbu.limbu;
private function set_limbu(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_limbu.limbu = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Linear_A is the set of Unicode characters in script Linear_A.
**/
var linear_A(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_linear_A():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_linear_a.linear_A;
private function set_linear_A(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_linear_a.linear_A = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Linear_B is the set of Unicode characters in script Linear_B.
**/
var linear_B(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_linear_B():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_linear_b.linear_B;
private function set_linear_B(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_linear_b.linear_B = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lisu is the set of Unicode characters in script Lisu.
**/
var lisu(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lisu():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lisu.lisu;
private function set_lisu(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lisu.lisu = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lycian is the set of Unicode characters in script Lycian.
**/
var lycian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lycian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lycian.lycian;
private function set_lycian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lycian.lycian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Lydian is the set of Unicode characters in script Lydian.
**/
var lydian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_lydian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_lydian.lydian;
private function set_lydian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_lydian.lydian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mahajani is the set of Unicode characters in script Mahajani.
**/
var mahajani(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mahajani():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mahajani.mahajani;
private function set_mahajani(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mahajani.mahajani = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Makasar is the set of Unicode characters in script Makasar.
**/
var makasar(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_makasar():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_makasar.makasar;
private function set_makasar(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_makasar.makasar = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Malayalam is the set of Unicode characters in script Malayalam.
**/
var malayalam(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_malayalam():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_malayalam.malayalam;
private function set_malayalam(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_malayalam.malayalam = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mandaic is the set of Unicode characters in script Mandaic.
**/
var mandaic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mandaic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mandaic.mandaic;
private function set_mandaic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mandaic.mandaic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Manichaean is the set of Unicode characters in script Manichaean.
**/
var manichaean(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_manichaean():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_manichaean.manichaean;
private function set_manichaean(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_manichaean.manichaean = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Marchen is the set of Unicode characters in script Marchen.
**/
var marchen(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_marchen():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_marchen.marchen;
private function set_marchen(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_marchen.marchen = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Masaram_Gondi is the set of Unicode characters in script Masaram_Gondi.
**/
var masaram_Gondi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_masaram_Gondi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_masaram_gondi.masaram_Gondi;
private function set_masaram_Gondi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_masaram_gondi.masaram_Gondi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Medefaidrin is the set of Unicode characters in script Medefaidrin.
**/
var medefaidrin(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_medefaidrin():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_medefaidrin.medefaidrin;
private function set_medefaidrin(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_medefaidrin.medefaidrin = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Meetei_Mayek is the set of Unicode characters in script Meetei_Mayek.
**/
var meetei_Mayek(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_meetei_Mayek():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_meetei_mayek.meetei_Mayek;
private function set_meetei_Mayek(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_meetei_mayek.meetei_Mayek = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mende_Kikakui is the set of Unicode characters in script Mende_Kikakui.
**/
var mende_Kikakui(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mende_Kikakui():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mende_kikakui.mende_Kikakui;
private function set_mende_Kikakui(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mende_kikakui.mende_Kikakui = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Meroitic_Cursive is the set of Unicode characters in script Meroitic_Cursive.
**/
var meroitic_Cursive(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_meroitic_Cursive():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_meroitic_cursive.meroitic_Cursive;
private function set_meroitic_Cursive(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_meroitic_cursive.meroitic_Cursive = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Meroitic_Hieroglyphs is the set of Unicode characters in script Meroitic_Hieroglyphs.
**/
var meroitic_Hieroglyphs(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_meroitic_Hieroglyphs():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_meroitic_hieroglyphs.meroitic_Hieroglyphs;
private function set_meroitic_Hieroglyphs(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_meroitic_hieroglyphs.meroitic_Hieroglyphs = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Miao is the set of Unicode characters in script Miao.
**/
var miao(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_miao():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_miao.miao;
private function set_miao(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_miao.miao = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Modi is the set of Unicode characters in script Modi.
**/
var modi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_modi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_modi.modi;
private function set_modi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_modi.modi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mongolian is the set of Unicode characters in script Mongolian.
**/
var mongolian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mongolian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mongolian.mongolian;
private function set_mongolian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mongolian.mongolian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Mro is the set of Unicode characters in script Mro.
**/
var mro(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_mro():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_mro.mro;
private function set_mro(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_mro.mro = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Multani is the set of Unicode characters in script Multani.
**/
var multani(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_multani():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_multani.multani;
private function set_multani(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_multani.multani = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Myanmar is the set of Unicode characters in script Myanmar.
**/
var myanmar(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_myanmar():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_myanmar.myanmar;
private function set_myanmar(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_myanmar.myanmar = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nabataean is the set of Unicode characters in script Nabataean.
**/
var nabataean(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nabataean():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nabataean.nabataean;
private function set_nabataean(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nabataean.nabataean = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nag_Mundari is the set of Unicode characters in script Nag_Mundari.
**/
var nag_Mundari(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nag_Mundari():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nag_mundari.nag_Mundari;
private function set_nag_Mundari(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nag_mundari.nag_Mundari = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nandinagari is the set of Unicode characters in script Nandinagari.
**/
var nandinagari(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nandinagari():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nandinagari.nandinagari;
private function set_nandinagari(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nandinagari.nandinagari = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * New_Tai_Lue is the set of Unicode characters in script New_Tai_Lue.
**/
var new_Tai_Lue(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_new_Tai_Lue():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_new_tai_lue.new_Tai_Lue;
private function set_new_Tai_Lue(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_new_tai_lue.new_Tai_Lue = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Newa is the set of Unicode characters in script Newa.
**/
var newa(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_newa():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_newa.newa;
private function set_newa(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_newa.newa = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nko is the set of Unicode characters in script Nko.
**/
var nko(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nko():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nko.nko;
private function set_nko(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nko.nko = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nushu is the set of Unicode characters in script Nushu.
**/
var nushu(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nushu():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nushu.nushu;
private function set_nushu(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nushu.nushu = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Nyiakeng_Puachue_Hmong is the set of Unicode characters in script Nyiakeng_Puachue_Hmong.
**/
var nyiakeng_Puachue_Hmong(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_nyiakeng_Puachue_Hmong():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_nyiakeng_puachue_hmong.nyiakeng_Puachue_Hmong;
private function set_nyiakeng_Puachue_Hmong(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_nyiakeng_puachue_hmong.nyiakeng_Puachue_Hmong = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ogham is the set of Unicode characters in script Ogham.
**/
var ogham(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ogham():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ogham.ogham;
private function set_ogham(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ogham.ogham = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ol_Chiki is the set of Unicode characters in script Ol_Chiki.
**/
var ol_Chiki(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ol_Chiki():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ol_chiki.ol_Chiki;
private function set_ol_Chiki(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ol_chiki.ol_Chiki = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Hungarian is the set of Unicode characters in script Old_Hungarian.
**/
var old_Hungarian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Hungarian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_hungarian.old_Hungarian;
private function set_old_Hungarian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_hungarian.old_Hungarian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Italic is the set of Unicode characters in script Old_Italic.
**/
var old_Italic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Italic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_italic.old_Italic;
private function set_old_Italic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_italic.old_Italic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_North_Arabian is the set of Unicode characters in script Old_North_Arabian.
**/
var old_North_Arabian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_North_Arabian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_north_arabian.old_North_Arabian;
private function set_old_North_Arabian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_north_arabian.old_North_Arabian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Permic is the set of Unicode characters in script Old_Permic.
**/
var old_Permic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Permic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_permic.old_Permic;
private function set_old_Permic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_permic.old_Permic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Persian is the set of Unicode characters in script Old_Persian.
**/
var old_Persian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Persian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_persian.old_Persian;
private function set_old_Persian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_persian.old_Persian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Sogdian is the set of Unicode characters in script Old_Sogdian.
**/
var old_Sogdian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Sogdian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_sogdian.old_Sogdian;
private function set_old_Sogdian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_sogdian.old_Sogdian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_South_Arabian is the set of Unicode characters in script Old_South_Arabian.
**/
var old_South_Arabian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_South_Arabian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_south_arabian.old_South_Arabian;
private function set_old_South_Arabian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_south_arabian.old_South_Arabian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Turkic is the set of Unicode characters in script Old_Turkic.
**/
var old_Turkic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Turkic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_turkic.old_Turkic;
private function set_old_Turkic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_turkic.old_Turkic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Old_Uyghur is the set of Unicode characters in script Old_Uyghur.
**/
var old_Uyghur(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_old_Uyghur():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_old_uyghur.old_Uyghur;
private function set_old_Uyghur(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_old_uyghur.old_Uyghur = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Oriya is the set of Unicode characters in script Oriya.
**/
var oriya(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_oriya():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_oriya.oriya;
private function set_oriya(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_oriya.oriya = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Osage is the set of Unicode characters in script Osage.
**/
var osage(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_osage():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_osage.osage;
private function set_osage(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_osage.osage = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Osmanya is the set of Unicode characters in script Osmanya.
**/
var osmanya(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_osmanya():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_osmanya.osmanya;
private function set_osmanya(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_osmanya.osmanya = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pahawh_Hmong is the set of Unicode characters in script Pahawh_Hmong.
**/
var pahawh_Hmong(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pahawh_Hmong():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pahawh_hmong.pahawh_Hmong;
private function set_pahawh_Hmong(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pahawh_hmong.pahawh_Hmong = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Palmyrene is the set of Unicode characters in script Palmyrene.
**/
var palmyrene(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_palmyrene():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_palmyrene.palmyrene;
private function set_palmyrene(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_palmyrene.palmyrene = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pau_Cin_Hau is the set of Unicode characters in script Pau_Cin_Hau.
**/
var pau_Cin_Hau(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pau_Cin_Hau():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pau_cin_hau.pau_Cin_Hau;
private function set_pau_Cin_Hau(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pau_cin_hau.pau_Cin_Hau = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Phags_Pa is the set of Unicode characters in script Phags_Pa.
**/
var phags_Pa(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_phags_Pa():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_phags_pa.phags_Pa;
private function set_phags_Pa(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_phags_pa.phags_Pa = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Phoenician is the set of Unicode characters in script Phoenician.
**/
var phoenician(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_phoenician():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_phoenician.phoenician;
private function set_phoenician(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_phoenician.phoenician = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Psalter_Pahlavi is the set of Unicode characters in script Psalter_Pahlavi.
**/
var psalter_Pahlavi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_psalter_Pahlavi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_psalter_pahlavi.psalter_Pahlavi;
private function set_psalter_Pahlavi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_psalter_pahlavi.psalter_Pahlavi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Rejang is the set of Unicode characters in script Rejang.
**/
var rejang(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_rejang():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_rejang.rejang;
private function set_rejang(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_rejang.rejang = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Runic is the set of Unicode characters in script Runic.
**/
var runic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_runic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_runic.runic;
private function set_runic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_runic.runic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Samaritan is the set of Unicode characters in script Samaritan.
**/
var samaritan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_samaritan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_samaritan.samaritan;
private function set_samaritan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_samaritan.samaritan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Saurashtra is the set of Unicode characters in script Saurashtra.
**/
var saurashtra(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_saurashtra():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_saurashtra.saurashtra;
private function set_saurashtra(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_saurashtra.saurashtra = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sharada is the set of Unicode characters in script Sharada.
**/
var sharada(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sharada():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sharada.sharada;
private function set_sharada(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sharada.sharada = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Shavian is the set of Unicode characters in script Shavian.
**/
var shavian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_shavian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_shavian.shavian;
private function set_shavian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_shavian.shavian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Siddham is the set of Unicode characters in script Siddham.
**/
var siddham(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_siddham():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_siddham.siddham;
private function set_siddham(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_siddham.siddham = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * SignWriting is the set of Unicode characters in script SignWriting.
**/
var signWriting(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_signWriting():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_signwriting.signWriting;
private function set_signWriting(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_signwriting.signWriting = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sinhala is the set of Unicode characters in script Sinhala.
**/
var sinhala(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sinhala():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sinhala.sinhala;
private function set_sinhala(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sinhala.sinhala = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sogdian is the set of Unicode characters in script Sogdian.
**/
var sogdian(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sogdian():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sogdian.sogdian;
private function set_sogdian(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sogdian.sogdian = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sora_Sompeng is the set of Unicode characters in script Sora_Sompeng.
**/
var sora_Sompeng(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sora_Sompeng():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sora_sompeng.sora_Sompeng;
private function set_sora_Sompeng(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sora_sompeng.sora_Sompeng = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Soyombo is the set of Unicode characters in script Soyombo.
**/
var soyombo(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_soyombo():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_soyombo.soyombo;
private function set_soyombo(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_soyombo.soyombo = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sundanese is the set of Unicode characters in script Sundanese.
**/
var sundanese(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sundanese():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sundanese.sundanese;
private function set_sundanese(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sundanese.sundanese = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Syloti_Nagri is the set of Unicode characters in script Syloti_Nagri.
**/
var syloti_Nagri(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_syloti_Nagri():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_syloti_nagri.syloti_Nagri;
private function set_syloti_Nagri(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_syloti_nagri.syloti_Nagri = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Syriac is the set of Unicode characters in script Syriac.
**/
var syriac(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_syriac():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_syriac.syriac;
private function set_syriac(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_syriac.syriac = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tagalog is the set of Unicode characters in script Tagalog.
**/
var tagalog(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tagalog():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tagalog.tagalog;
private function set_tagalog(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tagalog.tagalog = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tagbanwa is the set of Unicode characters in script Tagbanwa.
**/
var tagbanwa(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tagbanwa():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tagbanwa.tagbanwa;
private function set_tagbanwa(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tagbanwa.tagbanwa = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tai_Le is the set of Unicode characters in script Tai_Le.
**/
var tai_Le(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tai_Le():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tai_le.tai_Le;
private function set_tai_Le(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tai_le.tai_Le = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tai_Tham is the set of Unicode characters in script Tai_Tham.
**/
var tai_Tham(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tai_Tham():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tai_tham.tai_Tham;
private function set_tai_Tham(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tai_tham.tai_Tham = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tai_Viet is the set of Unicode characters in script Tai_Viet.
**/
var tai_Viet(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tai_Viet():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tai_viet.tai_Viet;
private function set_tai_Viet(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tai_viet.tai_Viet = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Takri is the set of Unicode characters in script Takri.
**/
var takri(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_takri():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_takri.takri;
private function set_takri(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_takri.takri = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tamil is the set of Unicode characters in script Tamil.
**/
var tamil(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tamil():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tamil.tamil;
private function set_tamil(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tamil.tamil = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tangsa is the set of Unicode characters in script Tangsa.
**/
var tangsa(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tangsa():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tangsa.tangsa;
private function set_tangsa(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tangsa.tangsa = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tangut is the set of Unicode characters in script Tangut.
**/
var tangut(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tangut():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tangut.tangut;
private function set_tangut(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tangut.tangut = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Telugu is the set of Unicode characters in script Telugu.
**/
var telugu(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_telugu():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_telugu.telugu;
private function set_telugu(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_telugu.telugu = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Thaana is the set of Unicode characters in script Thaana.
**/
var thaana(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_thaana():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_thaana.thaana;
private function set_thaana(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_thaana.thaana = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Thai is the set of Unicode characters in script Thai.
**/
var thai(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_thai():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_thai.thai;
private function set_thai(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_thai.thai = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tibetan is the set of Unicode characters in script Tibetan.
**/
var tibetan(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tibetan():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tibetan.tibetan;
private function set_tibetan(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tibetan.tibetan = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tifinagh is the set of Unicode characters in script Tifinagh.
**/
var tifinagh(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tifinagh():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tifinagh.tifinagh;
private function set_tifinagh(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tifinagh.tifinagh = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Tirhuta is the set of Unicode characters in script Tirhuta.
**/
var tirhuta(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_tirhuta():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_tirhuta.tirhuta;
private function set_tirhuta(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_tirhuta.tirhuta = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Toto is the set of Unicode characters in script Toto.
**/
var toto(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_toto():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_toto.toto;
private function set_toto(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_toto.toto = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ugaritic is the set of Unicode characters in script Ugaritic.
**/
var ugaritic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ugaritic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ugaritic.ugaritic;
private function set_ugaritic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ugaritic.ugaritic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Vai is the set of Unicode characters in script Vai.
**/
var vai(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_vai():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_vai.vai;
private function set_vai(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_vai.vai = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Vithkuqi is the set of Unicode characters in script Vithkuqi.
**/
var vithkuqi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_vithkuqi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_vithkuqi.vithkuqi;
private function set_vithkuqi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_vithkuqi.vithkuqi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Wancho is the set of Unicode characters in script Wancho.
**/
var wancho(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_wancho():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_wancho.wancho;
private function set_wancho(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_wancho.wancho = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Warang_Citi is the set of Unicode characters in script Warang_Citi.
**/
var warang_Citi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_warang_Citi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_warang_citi.warang_Citi;
private function set_warang_Citi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_warang_citi.warang_Citi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Yezidi is the set of Unicode characters in script Yezidi.
**/
var yezidi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_yezidi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_yezidi.yezidi;
private function set_yezidi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_yezidi.yezidi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Yi is the set of Unicode characters in script Yi.
**/
var yi(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_yi():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_yi.yi;
private function set_yi(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_yi.yi = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Zanabazar_Square is the set of Unicode characters in script Zanabazar_Square.
**/
var zanabazar_Square(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_zanabazar_Square():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_zanabazar_square.zanabazar_Square;
private function set_zanabazar_Square(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_zanabazar_square.zanabazar_Square = v;
    return v;
}
/**
    * Scripts is the set of Unicode script tables.
    
    
**/
var scripts(get, set) : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_scripts():go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_scripts.scripts;
private function set_scripts(v:go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_scripts.scripts = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * ASCII_Hex_Digit is the set of Unicode characters with property ASCII_Hex_Digit.
**/
var aSCII_Hex_Digit(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_aSCII_Hex_Digit():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ascii_hex_digit.aSCII_Hex_Digit;
private function set_aSCII_Hex_Digit(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ascii_hex_digit.aSCII_Hex_Digit = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Bidi_Control is the set of Unicode characters with property Bidi_Control.
**/
var bidi_Control(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_bidi_Control():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_bidi_control.bidi_Control;
private function set_bidi_Control(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_bidi_control.bidi_Control = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Dash is the set of Unicode characters with property Dash.
**/
var dash(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_dash():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_dash.dash;
private function set_dash(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_dash.dash = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Deprecated is the set of Unicode characters with property Deprecated.
**/
var deprecated(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_deprecated():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_deprecated.deprecated;
private function set_deprecated(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_deprecated.deprecated = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Diacritic is the set of Unicode characters with property Diacritic.
**/
var diacritic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_diacritic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_diacritic.diacritic;
private function set_diacritic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_diacritic.diacritic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Extender is the set of Unicode characters with property Extender.
**/
var extender(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_extender():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_extender.extender;
private function set_extender(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_extender.extender = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hex_Digit is the set of Unicode characters with property Hex_Digit.
**/
var hex_Digit(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hex_Digit():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hex_digit.hex_Digit;
private function set_hex_Digit(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hex_digit.hex_Digit = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Hyphen is the set of Unicode characters with property Hyphen.
**/
var hyphen(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_hyphen():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_hyphen.hyphen;
private function set_hyphen(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_hyphen.hyphen = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * IDS_Binary_Operator is the set of Unicode characters with property IDS_Binary_Operator.
**/
var iDS_Binary_Operator(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_iDS_Binary_Operator():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ids_binary_operator.iDS_Binary_Operator;
private function set_iDS_Binary_Operator(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ids_binary_operator.iDS_Binary_Operator = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * IDS_Trinary_Operator is the set of Unicode characters with property IDS_Trinary_Operator.
**/
var iDS_Trinary_Operator(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_iDS_Trinary_Operator():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ids_trinary_operator.iDS_Trinary_Operator;
private function set_iDS_Trinary_Operator(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ids_trinary_operator.iDS_Trinary_Operator = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Ideographic is the set of Unicode characters with property Ideographic.
**/
var ideographic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_ideographic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_ideographic.ideographic;
private function set_ideographic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_ideographic.ideographic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Join_Control is the set of Unicode characters with property Join_Control.
**/
var join_Control(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_join_Control():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_join_control.join_Control;
private function set_join_Control(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_join_control.join_Control = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Logical_Order_Exception is the set of Unicode characters with property Logical_Order_Exception.
**/
var logical_Order_Exception(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_logical_Order_Exception():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_logical_order_exception.logical_Order_Exception;
private function set_logical_Order_Exception(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_logical_order_exception.logical_Order_Exception = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Noncharacter_Code_Point is the set of Unicode characters with property Noncharacter_Code_Point.
**/
var noncharacter_Code_Point(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_noncharacter_Code_Point():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_noncharacter_code_point.noncharacter_Code_Point;
private function set_noncharacter_Code_Point(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_noncharacter_code_point.noncharacter_Code_Point = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Alphabetic is the set of Unicode characters with property Other_Alphabetic.
**/
var other_Alphabetic(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Alphabetic():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_alphabetic.other_Alphabetic;
private function set_other_Alphabetic(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_alphabetic.other_Alphabetic = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Default_Ignorable_Code_Point is the set of Unicode characters with property Other_Default_Ignorable_Code_Point.
**/
var other_Default_Ignorable_Code_Point(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Default_Ignorable_Code_Point():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_default_ignorable_code_point.other_Default_Ignorable_Code_Point;
private function set_other_Default_Ignorable_Code_Point(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_default_ignorable_code_point.other_Default_Ignorable_Code_Point = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Grapheme_Extend is the set of Unicode characters with property Other_Grapheme_Extend.
**/
var other_Grapheme_Extend(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Grapheme_Extend():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_grapheme_extend.other_Grapheme_Extend;
private function set_other_Grapheme_Extend(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_grapheme_extend.other_Grapheme_Extend = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_ID_Continue is the set of Unicode characters with property Other_ID_Continue.
**/
var other_ID_Continue(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_ID_Continue():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_id_continue.other_ID_Continue;
private function set_other_ID_Continue(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_id_continue.other_ID_Continue = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_ID_Start is the set of Unicode characters with property Other_ID_Start.
**/
var other_ID_Start(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_ID_Start():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_id_start.other_ID_Start;
private function set_other_ID_Start(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_id_start.other_ID_Start = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Lowercase is the set of Unicode characters with property Other_Lowercase.
**/
var other_Lowercase(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Lowercase():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_lowercase.other_Lowercase;
private function set_other_Lowercase(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_lowercase.other_Lowercase = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Math is the set of Unicode characters with property Other_Math.
**/
var other_Math(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Math():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_math.other_Math;
private function set_other_Math(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_math.other_Math = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Other_Uppercase is the set of Unicode characters with property Other_Uppercase.
**/
var other_Uppercase(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_other_Uppercase():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_other_uppercase.other_Uppercase;
private function set_other_Uppercase(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_other_uppercase.other_Uppercase = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pattern_Syntax is the set of Unicode characters with property Pattern_Syntax.
**/
var pattern_Syntax(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pattern_Syntax():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pattern_syntax.pattern_Syntax;
private function set_pattern_Syntax(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pattern_syntax.pattern_Syntax = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Pattern_White_Space is the set of Unicode characters with property Pattern_White_Space.
**/
var pattern_White_Space(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_pattern_White_Space():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_pattern_white_space.pattern_White_Space;
private function set_pattern_White_Space(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_pattern_white_space.pattern_White_Space = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Prepended_Concatenation_Mark is the set of Unicode characters with property Prepended_Concatenation_Mark.
**/
var prepended_Concatenation_Mark(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_prepended_Concatenation_Mark():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_prepended_concatenation_mark.prepended_Concatenation_Mark;
private function set_prepended_Concatenation_Mark(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_prepended_concatenation_mark.prepended_Concatenation_Mark = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Quotation_Mark is the set of Unicode characters with property Quotation_Mark.
**/
var quotation_Mark(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_quotation_Mark():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_quotation_mark.quotation_Mark;
private function set_quotation_Mark(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_quotation_mark.quotation_Mark = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Radical is the set of Unicode characters with property Radical.
**/
var radical(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_radical():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_radical.radical;
private function set_radical(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_radical.radical = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Regional_Indicator is the set of Unicode characters with property Regional_Indicator.
**/
var regional_Indicator(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_regional_Indicator():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_regional_indicator.regional_Indicator;
private function set_regional_Indicator(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_regional_indicator.regional_Indicator = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * STerm is an alias for Sentence_Terminal.
**/
var sTerm(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sTerm():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sterm.sTerm;
private function set_sTerm(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sterm.sTerm = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Sentence_Terminal is the set of Unicode characters with property Sentence_Terminal.
**/
var sentence_Terminal(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_sentence_Terminal():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_sentence_terminal.sentence_Terminal;
private function set_sentence_Terminal(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_sentence_terminal.sentence_Terminal = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Soft_Dotted is the set of Unicode characters with property Soft_Dotted.
**/
var soft_Dotted(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_soft_Dotted():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_soft_dotted.soft_Dotted;
private function set_soft_Dotted(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_soft_dotted.soft_Dotted = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Terminal_Punctuation is the set of Unicode characters with property Terminal_Punctuation.
**/
var terminal_Punctuation(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_terminal_Punctuation():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_terminal_punctuation.terminal_Punctuation;
private function set_terminal_Punctuation(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_terminal_punctuation.terminal_Punctuation = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Unified_Ideograph is the set of Unicode characters with property Unified_Ideograph.
**/
var unified_Ideograph(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_unified_Ideograph():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_unified_ideograph.unified_Ideograph;
private function set_unified_Ideograph(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_unified_ideograph.unified_Ideograph = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * Variation_Selector is the set of Unicode characters with property Variation_Selector.
**/
var variation_Selector(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_variation_Selector():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_variation_selector.variation_Selector;
private function set_variation_Selector(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_variation_selector.variation_Selector = v;
    return v;
}
/**
    * These variables have type *RangeTable.
    
    * White_Space is the set of Unicode characters with property White_Space.
**/
var white_Space(get, set) : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>;
private function get_white_Space():go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> return go._internal.unicode.Unicode_white_space.white_Space;
private function set_white_Space(v:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>):go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable> {
    go._internal.unicode.Unicode_white_space.white_Space = v;
    return v;
}
/**
    * Properties is the set of Unicode property tables.
    
    
**/
var properties(get, set) : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_properties():go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_properties.properties;
private function set_properties(v:go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_properties.properties = v;
    return v;
}
/**
    * CaseRanges is the table describing case mappings for all letters with
    * non-self mappings.
    
    
**/
var caseRanges(get, set) : go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>;
private function get_caseRanges():go.Slice<go._internal.unicode.Unicode_caserange.CaseRange> return go._internal.unicode.Unicode_caseranges.caseRanges;
private function set_caseRanges(v:go.Slice<go._internal.unicode.Unicode_caserange.CaseRange>):go.Slice<go._internal.unicode.Unicode_caserange.CaseRange> {
    go._internal.unicode.Unicode_caseranges.caseRanges = v;
    return v;
}
/**
    * FoldCategory maps a category name to a table of
    * code points outside the category that are equivalent under
    * simple case folding to code points inside the category.
    * If there is no entry for a category name, there are no such points.
    
    
**/
var foldCategory(get, set) : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_foldCategory():go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_foldcategory.foldCategory;
private function set_foldCategory(v:go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_foldcategory.foldCategory = v;
    return v;
}
/**
    * FoldScript maps a script name to a table of
    * code points outside the script that are equivalent under
    * simple case folding to code points inside the script.
    * If there is no entry for a script name, there are no such points.
    
    
**/
var foldScript(get, set) : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>;
private function get_foldScript():go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> return go._internal.unicode.Unicode_foldscript.foldScript;
private function set_foldScript(v:go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> {
    go._internal.unicode.Unicode_foldscript.foldScript = v;
    return v;
}
/**
    * RangeTable defines a set of Unicode code points by listing the ranges of
    * code points within the set. The ranges are listed in two slices
    * to save space: a slice of 16-bit ranges and a slice of 32-bit ranges.
    * The two slices must be in sorted order and non-overlapping.
    * Also, R32 should contain only values >= 0x10000 (1<<16).
    
    
    * @see https://pkg.go.dev/unicode/#RangeTable
**/
@:eager typedef RangeTable = go._internal.unicode.Unicode_rangetable.RangeTable;
/**
    * Range16 represents of a range of 16-bit Unicode code points. The range runs from Lo to Hi
    * inclusive and has the specified stride.
    
    
    * @see https://pkg.go.dev/unicode/#Range16
**/
@:eager typedef Range16 = go._internal.unicode.Unicode_range16.Range16;
/**
    * Range32 represents of a range of Unicode code points and is used when one or
    * more of the values will not fit in 16 bits. The range runs from Lo to Hi
    * inclusive and has the specified stride. Lo and Hi must always be >= 1<<16.
    
    
    * @see https://pkg.go.dev/unicode/#Range32
**/
@:eager typedef Range32 = go._internal.unicode.Unicode_range32.Range32;
/**
    * CaseRange represents a range of Unicode code points for simple (one
    * code point to one code point) case conversion.
    * The range runs from Lo to Hi inclusive, with a fixed stride of 1. Deltas
    * are the number to add to the code point to reach the code point for a
    * different case for that character. They may be negative. If zero, it
    * means the character is in the corresponding case. There is a special
    * case representing sequences of alternating corresponding Upper and Lower
    * pairs. It appears with a fixed Delta of
    * 
    * 	{UpperLower, UpperLower, UpperLower}
    * 
    * The constant UpperLower has an otherwise impossible delta value.
    
    
    * @see https://pkg.go.dev/unicode/#CaseRange
**/
@:eager typedef CaseRange = go._internal.unicode.Unicode_caserange.CaseRange;
/**
    * SpecialCase represents language-specific case mappings such as Turkish.
    * Methods of SpecialCase customize (by overriding) the standard mappings.
    * @see https://pkg.go.dev/unicode/#SpecialCase
**/
@:eager typedef SpecialCase = go._internal.unicode.Unicode_specialcase.SpecialCase;
@:eager typedef RangeTable_asInterface = go._internal.unicode.Unicode_rangetable_asinterface.RangeTable_asInterface;
@:eager typedef RangeTablePointer = go._internal.unicode.Unicode_rangetablepointer.RangeTablePointer;
@:eager typedef Range16_asInterface = go._internal.unicode.Unicode_range16_asinterface.Range16_asInterface;
@:eager typedef Range16Pointer = go._internal.unicode.Unicode_range16pointer.Range16Pointer;
@:eager typedef Range32_asInterface = go._internal.unicode.Unicode_range32_asinterface.Range32_asInterface;
@:eager typedef Range32Pointer = go._internal.unicode.Unicode_range32pointer.Range32Pointer;
@:eager typedef CaseRange_asInterface = go._internal.unicode.Unicode_caserange_asinterface.CaseRange_asInterface;
@:eager typedef CaseRangePointer = go._internal.unicode.Unicode_caserangepointer.CaseRangePointer;
@:eager typedef SpecialCase_asInterface = go._internal.unicode.Unicode_specialcase_asinterface.SpecialCase_asInterface;
@:eager typedef SpecialCasePointer = go._internal.unicode.Unicode_specialcasepointer.SpecialCasePointer;
@:eager typedef RangeTablePointer_asInterface = go._internal.unicode.Unicode_rangetablepointer_asinterface.RangeTablePointer_asInterface;
@:eager typedef RangeTablePointerPointer = go._internal.unicode.Unicode_rangetablepointerpointer.RangeTablePointerPointer;
@:eager typedef Range16Pointer_asInterface = go._internal.unicode.Unicode_range16pointer_asinterface.Range16Pointer_asInterface;
@:eager typedef Range16PointerPointer = go._internal.unicode.Unicode_range16pointerpointer.Range16PointerPointer;
@:eager typedef Range32Pointer_asInterface = go._internal.unicode.Unicode_range32pointer_asinterface.Range32Pointer_asInterface;
@:eager typedef Range32PointerPointer = go._internal.unicode.Unicode_range32pointerpointer.Range32PointerPointer;
@:eager typedef CaseRangePointer_asInterface = go._internal.unicode.Unicode_caserangepointer_asinterface.CaseRangePointer_asInterface;
@:eager typedef CaseRangePointerPointer = go._internal.unicode.Unicode_caserangepointerpointer.CaseRangePointerPointer;
@:eager typedef SpecialCasePointer_asInterface = go._internal.unicode.Unicode_specialcasepointer_asinterface.SpecialCasePointer_asInterface;
@:eager typedef SpecialCasePointerPointer = go._internal.unicode.Unicode_specialcasepointerpointer.SpecialCasePointerPointer;
/**
    * Package unicode provides data and functions to test some properties of
    * Unicode code points.
**/
class Unicode {
    /**
        * IsDigit reports whether the rune is a decimal digit.
        * @see https://pkg.go.dev/unicode/#IsDigit
    **/
    static public inline function isDigit(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isdigit.isDigit(_r);
    /**
        * IsGraphic reports whether the rune is defined as a Graphic by Unicode.
        * Such characters include letters, marks, numbers, punctuation, symbols, and
        * spaces, from categories L, M, N, P, S, Zs.
        * @see https://pkg.go.dev/unicode/#IsGraphic
    **/
    static public inline function isGraphic(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isgraphic.isGraphic(_r);
    /**
        * IsPrint reports whether the rune is defined as printable by Go. Such
        * characters include letters, marks, numbers, punctuation, symbols, and the
        * ASCII space character, from categories L, M, N, P, S and the ASCII space
        * character. This categorization is the same as IsGraphic except that the
        * only spacing character is ASCII space, U+0020.
        * @see https://pkg.go.dev/unicode/#IsPrint
    **/
    static public inline function isPrint(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isprint.isPrint(_r);
    /**
        * IsOneOf reports whether the rune is a member of one of the ranges.
        * The function "In" provides a nicer signature and should be used in preference to IsOneOf.
        * @see https://pkg.go.dev/unicode/#IsOneOf
    **/
    static public inline function isOneOf(_ranges:go.Slice<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>, _r:go.GoInt32):Bool return go._internal.unicode.Unicode_isoneof.isOneOf(_ranges, _r);
    /**
        * In reports whether the rune is a member of one of the ranges.
        * @see https://pkg.go.dev/unicode/#In_
    **/
    static public inline function in_(_r:go.GoInt32, _ranges:haxe.Rest<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>):Bool return go._internal.unicode.Unicode_in_.in_(_r, ...[for (i in _ranges) i]);
    /**
        * IsControl reports whether the rune is a control character.
        * The C (Other) Unicode category includes more code points
        * such as surrogates; use Is(C, r) to test for them.
        * @see https://pkg.go.dev/unicode/#IsControl
    **/
    static public inline function isControl(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_iscontrol.isControl(_r);
    /**
        * IsLetter reports whether the rune is a letter (category L).
        * @see https://pkg.go.dev/unicode/#IsLetter
    **/
    static public inline function isLetter(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isletter.isLetter(_r);
    /**
        * IsMark reports whether the rune is a mark character (category M).
        * @see https://pkg.go.dev/unicode/#IsMark
    **/
    static public inline function isMark(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_ismark.isMark(_r);
    /**
        * IsNumber reports whether the rune is a number (category N).
        * @see https://pkg.go.dev/unicode/#IsNumber
    **/
    static public inline function isNumber(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isnumber.isNumber(_r);
    /**
        * IsPunct reports whether the rune is a Unicode punctuation character
        * (category P).
        * @see https://pkg.go.dev/unicode/#IsPunct
    **/
    static public inline function isPunct(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_ispunct.isPunct(_r);
    /**
        * IsSpace reports whether the rune is a space character as defined
        * by Unicode's White Space property; in the Latin-1 space
        * this is
        * 
        * 	'\t', '\n', '\v', '\f', '\r', ' ', U+0085 (NEL), U+00A0 (NBSP).
        * 
        * Other definitions of spacing characters are set by category
        * Z and property Pattern_White_Space.
        * @see https://pkg.go.dev/unicode/#IsSpace
    **/
    static public inline function isSpace(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isspace.isSpace(_r);
    /**
        * IsSymbol reports whether the rune is a symbolic character.
        * @see https://pkg.go.dev/unicode/#IsSymbol
    **/
    static public inline function isSymbol(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_issymbol.isSymbol(_r);
    /**
        * Is reports whether the rune is in the specified table of ranges.
        * @see https://pkg.go.dev/unicode/#Is_
    **/
    static public inline function is_(_rangeTab:go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>, _r:go.GoInt32):Bool return go._internal.unicode.Unicode_is_.is_(_rangeTab, _r);
    /**
        * IsUpper reports whether the rune is an upper case letter.
        * @see https://pkg.go.dev/unicode/#IsUpper
    **/
    static public inline function isUpper(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_isupper.isUpper(_r);
    /**
        * IsLower reports whether the rune is a lower case letter.
        * @see https://pkg.go.dev/unicode/#IsLower
    **/
    static public inline function isLower(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_islower.isLower(_r);
    /**
        * IsTitle reports whether the rune is a title case letter.
        * @see https://pkg.go.dev/unicode/#IsTitle
    **/
    static public inline function isTitle(_r:go.GoInt32):Bool return go._internal.unicode.Unicode_istitle.isTitle(_r);
    /**
        * To maps the rune to the specified case: UpperCase, LowerCase, or TitleCase.
        * @see https://pkg.go.dev/unicode/#To
    **/
    static public inline function to(__case:go.GoInt, _r:go.GoInt32):go.GoInt32 return go._internal.unicode.Unicode_to.to(__case, _r);
    /**
        * ToUpper maps the rune to upper case.
        * @see https://pkg.go.dev/unicode/#ToUpper
    **/
    static public inline function toUpper(_r:go.GoInt32):go.GoInt32 return go._internal.unicode.Unicode_toupper.toUpper(_r);
    /**
        * ToLower maps the rune to lower case.
        * @see https://pkg.go.dev/unicode/#ToLower
    **/
    static public inline function toLower(_r:go.GoInt32):go.GoInt32 return go._internal.unicode.Unicode_tolower.toLower(_r);
    /**
        * ToTitle maps the rune to title case.
        * @see https://pkg.go.dev/unicode/#ToTitle
    **/
    static public inline function toTitle(_r:go.GoInt32):go.GoInt32 return go._internal.unicode.Unicode_totitle.toTitle(_r);
    /**
        * SimpleFold iterates over Unicode code points equivalent under
        * the Unicode-defined simple case folding. Among the code points
        * equivalent to rune (including rune itself), SimpleFold returns the
        * smallest rune > r if one exists, or else the smallest rune >= 0.
        * If r is not a valid Unicode code point, SimpleFold(r) returns r.
        * 
        * For example:
        * 
        * 	SimpleFold('A') = 'a'
        * 	SimpleFold('a') = 'A'
        * 
        * 	SimpleFold('K') = 'k'
        * 	SimpleFold('k') = '\u212A' (Kelvin symbol, K)
        * 	SimpleFold('\u212A') = 'K'
        * 
        * 	SimpleFold('1') = '1'
        * 
        * 	SimpleFold(-2) = -2
        * @see https://pkg.go.dev/unicode/#SimpleFold
    **/
    static public inline function simpleFold(_r:go.GoInt32):go.GoInt32 return go._internal.unicode.Unicode_simplefold.simpleFold(_r);
}
