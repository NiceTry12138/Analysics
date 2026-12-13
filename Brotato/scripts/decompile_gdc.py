import os
import struct
import sys

# Godot 3.x (bytecode version 13) GDScriptTokenizer::Token enum
TOKENS_V13 = [
    "EMPTY",
    "ANNOTATION",  # Wait - in Godot 3.x index 1 is IDENTIFIER! Let's use exact Godot 3.x enum:
]

# Exact Godot 3.x modules/gdscript/gdscript_tokenizer.h enum Token (bytecode version 13)
TOKENS_GODOT3 = [
    "EMPTY",             # 0
    "IDENTIFIER",        # 1
    "CONSTANT",          # 2
    "SELF",              # 3
    "BUILT_IN_TYPE",     # 4
    "BUILT_IN_FUNC",     # 5
    "OP_IN",             # 6
    "OP_EQUAL",          # 7
    "OP_NOT_EQUAL",      # 8
    "OP_LESS",           # 9
    "OP_LESS_EQUAL",     # 10
    "OP_GREATER",        # 11
    "OP_GREATER_EQUAL",  # 12
    "OP_AND",            # 13
    "OP_OR",             # 14
    "OP_NOT",            # 15
    "OP_ADD",            # 16
    "OP_SUB",            # 17
    "OP_MUL",            # 18
    "OP_DIV",            # 19
    "OP_MOD",            # 20
    "OP_SHIFT_LEFT",     # 21
    "OP_SHIFT_RIGHT",    # 22
    "OP_ASSIGN",         # 23
    "OP_ASSIGN_ADD",     # 24
    "OP_ASSIGN_SUB",     # 25
    "OP_ASSIGN_MUL",     # 26
    "OP_ASSIGN_DIV",     # 27
    "OP_ASSIGN_MOD",     # 28
    "OP_ASSIGN_SHIFT_LEFT",  # 29
    "OP_ASSIGN_SHIFT_RIGHT", # 30
    "OP_ASSIGN_BIT_AND", # 31
    "OP_ASSIGN_BIT_OR",  # 32
    "OP_ASSIGN_BIT_XOR", # 33
    "OP_BIT_AND",        # 34
    "OP_BIT_OR",         # 35
    "OP_BIT_XOR",        # 36
    "OP_BIT_INVERT",     # 37
    "CF_IF",             # 38
    "CF_ELIF",           # 39
    "CF_ELSE",           # 40
    "CF_FOR",            # 41
    "CF_WHILE",          # 42
    "CF_BREAK",          # 43
    "CF_CONTINUE",       # 44
    "CF_PASS",           # 45
    "CF_RETURN",         # 46
    "CF_MATCH",          # 47
    "PR_FUNCTION",       # 48
    "PR_CLASS",          # 49
    "PR_CLASS_NAME",     # 50
    "PR_EXTENDS",        # 51
    "PR_IS",             # 52
    "PR_ONREADY",        # 53
    "PR_TOOL",           # 54
    "PR_STATIC",         # 55
    "PR_EXPORT",         # 56
    "PR_SETGET",         # 57
    "PR_CONST",          # 58
    "PR_VAR",            # 59
    "PR_AS",             # 60
    "PR_VOID",           # 61
    "PR_ENUM",           # 62
    "PR_PRELOAD",        # 63
    "PR_ASSERT",         # 64
    "PR_YIELD",          # 65
    "PR_SIGNAL",         # 66
    "PR_BREAKPOINT",     # 67
    "PR_REMOTE",         # 68
    "PR_SYNC",           # 69
    "PR_MASTER",         # 70
    "PR_SLAVE",          # 71
    "PR_PUPPET",         # 72
    "PR_REMOTESYNC",     # 73
    "PR_MASTERSYNC",     # 74
    "PR_PUPPETSYNC",     # 75
    "BRACKET_OPEN",      # 76
    "BRACKET_CLOSE",     # 77
    "CURLY_BRACKET_OPEN",# 78
    "CURLY_BRACKET_CLOSE",# 79
    "PARENTHESIS_OPEN",  # 80
    "PARENTHESIS_CLOSE", # 81
    "COMMA",             # 82
    "SEMICOLON",         # 83
    "PERIOD",            # 84
    "QUESTION_MARK",     # 85
    "COLON",             # 86
    "DOLLAR",            # 87
    "FORWARD_ARROW",     # 88
    "NEWLINE",           # 89
    "CONST_PI",          # 90
    "CONST_TAU",         # 91
    "WILDCARD",          # 92
    "CONST_INF",         # 93
    "CONST_NAN",         # 94
    "ERROR",             # 95
    "EOF",               # 96
    "CURSOR",            # 97
]

BUILTIN_TYPES = [
    "null", "bool", "int", "float", "String", "Vector2", "Rect2", "Vector3",
    "Transform2D", "Plane", "Quat", "AABB", "Basis", "Transform", "Color",
    "NodePath", "RID", "Object", "Dictionary", "Array", "PoolByteArray",
    "PoolIntArray", "PoolRealArray", "PoolStringArray", "PoolVector2Array",
    "PoolVector3Array", "PoolColorArray"
]

BUILTIN_FUNCS_3X = [
    "sin", "cos", "tan", "sinh", "cosh", "tanh", "asin", "acos", "atan", "atan2",
    "sqrt", "fmod", "fposmod", "posmod", "floor", "ceil", "round", "abs", "sign",
    "pow", "log", "exp", "is_nan", "is_inf", "is_equal_approx", "is_zero_approx",
    "ease", "decimals", "step_decimals", "stepify", "lerp", "lerp_angle",
    "inverse_lerp", "range_lerp", "smoothstep", "move_toward", "dectime",
    "randomize", "randi", "randf", "rand_range", "seed", "rand_seed", "deg2rad",
    "rad2deg", "linear2db", "db2linear", "polar2cartesian", "cartesian2polar",
    "wrapi", "wrapf", "max", "min", "clamp", "nearest_po2", "weakref", "funcref",
    "convert", "typeof", "type_exists", "char", "ord", "str", "print", "printt",
    "prints", "printerr", "printraw", "print_debug", "push_error", "push_warning",
    "var2str", "str2var", "var2bytes", "bytes2var", "range", "load", "inst2dict",
    "dict2inst", "validate_json", "parse_json", "to_json", "hash", "Color8",
    "ColorN", "print_stack", "get_stack", "instance_from_id", "len", "is_instance_valid",
    "deep_equal"
]

TOKEN_TEXT = {
    "SELF": "self",
    "OP_IN": " in ",
    "OP_EQUAL": " == ",
    "OP_NOT_EQUAL": " != ",
    "OP_LESS": " < ",
    "OP_LESS_EQUAL": " <= ",
    "OP_GREATER": " > ",
    "OP_GREATER_EQUAL": " >= ",
    "OP_AND": " and ",
    "OP_OR": " or ",
    "OP_NOT": "not ",
    "OP_ADD": " + ",
    "OP_SUB": " - ",
    "OP_MUL": " * ",
    "OP_DIV": " / ",
    "OP_MOD": " % ",
    "OP_SHIFT_LEFT": " << ",
    "OP_SHIFT_RIGHT": " >> ",
    "OP_ASSIGN": " = ",
    "OP_ASSIGN_ADD": " += ",
    "OP_ASSIGN_SUB": " -= ",
    "OP_ASSIGN_MUL": " *= ",
    "OP_ASSIGN_DIV": " /= ",
    "OP_ASSIGN_MOD": " %= ",
    "OP_ASSIGN_SHIFT_LEFT": " <<= ",
    "OP_ASSIGN_SHIFT_RIGHT": " >>= ",
    "OP_ASSIGN_BIT_AND": " &= ",
    "OP_ASSIGN_BIT_OR": " |= ",
    "OP_ASSIGN_BIT_XOR": " ^= ",
    "OP_BIT_AND": " & ",
    "OP_BIT_OR": " | ",
    "OP_BIT_XOR": " ^ ",
    "OP_BIT_INVERT": "~",
    "CF_IF": "if ",
    "CF_ELIF": "elif ",
    "CF_ELSE": "else",
    "CF_FOR": "for ",
    "CF_WHILE": "while ",
    "CF_BREAK": "break",
    "CF_CONTINUE": "continue",
    "CF_PASS": "pass",
    "CF_RETURN": "return ",
    "CF_MATCH": "match ",
    "PR_FUNCTION": "func ",
    "PR_CLASS": "class ",
    "PR_CLASS_NAME": "class_name ",
    "PR_EXTENDS": "extends ",
    "PR_IS": " is ",
    "PR_ONREADY": "onready ",
    "PR_TOOL": "tool",
    "PR_STATIC": "static ",
    "PR_EXPORT": "export",
    "PR_SETGET": " setget ",
    "PR_CONST": "const ",
    "PR_VAR": "var ",
    "PR_AS": " as ",
    "PR_VOID": "void",
    "PR_ENUM": "enum ",
    "PR_PRELOAD": "preload",
    "PR_ASSERT": "assert",
    "PR_YIELD": "yield",
    "PR_SIGNAL": "signal ",
    "PR_BREAKPOINT": "breakpoint",
    "PR_REMOTE": "remote ",
    "PR_SYNC": "sync ",
    "PR_MASTER": "master ",
    "PR_SLAVE": "slave ",
    "PR_PUPPET": "puppet ",
    "PR_REMOTESYNC": "remotesync ",
    "PR_MASTERSYNC": "mastersync ",
    "PR_PUPPETSYNC": "puppetsync ",
    "BRACKET_OPEN": "[",
    "BRACKET_CLOSE": "]",
    "CURLY_BRACKET_OPEN": "{",
    "CURLY_BRACKET_CLOSE": "}",
    "PARENTHESIS_OPEN": "(",
    "PARENTHESIS_CLOSE": ")",
    "COMMA": ", ",
    "SEMICOLON": "; ",
    "PERIOD": ".",
    "QUESTION_MARK": "?",
    "COLON": ":",
    "DOLLAR": "$",
    "FORWARD_ARROW": " -> ",
    "CONST_PI": "PI",
    "CONST_TAU": "TAU",
    "WILDCARD": "_",
    "CONST_INF": "INF",
    "CONST_NAN": "NAN",
}

def read_variant(buf, pos):
    raw_type = struct.unpack_from("<I", buf, pos)[0]
    pos += 4
    vtype = raw_type & 0xFFFF
    flags = raw_type >> 16
    if vtype == 0: # NIL
        return "null", pos
    elif vtype == 1: # BOOL
        val = struct.unpack_from("<I", buf, pos)[0] != 0
        return ("true" if val else "false"), pos + 4
    elif vtype == 2: # INT
        if flags & 1:
            val = struct.unpack_from("<q", buf, pos)[0]
            return str(val), pos + 8
        else:
            val = struct.unpack_from("<i", buf, pos)[0]
            return str(val), pos + 4
    elif vtype == 3: # REAL
        if flags & 1:
            val = struct.unpack_from("<d", buf, pos)[0]
            return repr(val), pos + 8
        else:
            val = struct.unpack_from("<f", buf, pos)[0]
            return repr(round(val, 6)), pos + 4
    elif vtype == 4: # STRING
        slen = struct.unpack_from("<I", buf, pos)[0]
        pos += 4
        s = buf[pos:pos+slen].decode("utf-8", errors="replace")
        pos += slen
        if slen % 4 != 0:
            pos += 4 - (slen % 4)
        return repr(s).replace("'", '"'), pos
    elif vtype == 5: # VECTOR2
        x, y = struct.unpack_from("<ff", buf, pos)
        return f"Vector2({round(x,6)}, {round(y,6)})", pos + 8
    elif vtype == 6: # RECT2
        x, y, w, h = struct.unpack_from("<ffff", buf, pos)
        return f"Rect2({x}, {y}, {w}, {h})", pos + 16
    elif vtype == 7: # VECTOR3
        x, y, z = struct.unpack_from("<fff", buf, pos)
        return f"Vector3({x}, {y}, {z})", pos + 12
    elif vtype == 8: # TRANSFORM2D
        vals = struct.unpack_from("<6f", buf, pos)
        return f"Transform2D{vals}", pos + 24
    elif vtype == 9: # PLANE
        vals = struct.unpack_from("<4f", buf, pos)
        return f"Plane{vals}", pos + 16
    elif vtype == 10: # QUAT
        vals = struct.unpack_from("<4f", buf, pos)
        return f"Quat{vals}", pos + 16
    elif vtype == 11: # AABB
        vals = struct.unpack_from("<6f", buf, pos)
        return f"AABB{vals}", pos + 24
    elif vtype == 12: # BASIS
        vals = struct.unpack_from("<9f", buf, pos)
        return f"Basis{vals}", pos + 36
    elif vtype == 13: # TRANSFORM
        vals = struct.unpack_from("<12f", buf, pos)
        return f"Transform{vals}", pos + 48
    elif vtype == 14: # COLOR
        r, g, b, a = struct.unpack_from("<ffff", buf, pos)
        return f"Color({round(r,4)}, {round(g,4)}, {round(b,4)}, {round(a,4)})", pos + 16
    elif vtype == 15: # NODE_PATH
        hdr = struct.unpack_from("<I", buf, pos)[0]
        pos += 4
        if hdr & 0x80000000:
            name_count = hdr & 0x7FFFFFFF
            subname_count = struct.unpack_from("<I", buf, pos)[0]; pos += 4
            np_flags = struct.unpack_from("<I", buf, pos)[0]; pos += 4
            names = []
            for _ in range(name_count):
                slen = struct.unpack_from("<I", buf, pos)[0]; pos += 4
                names.append(buf[pos:pos+slen].decode("utf-8", errors="replace"))
                pos += slen + ((4 - (slen % 4)) % 4)
            subnames = []
            for _ in range(subname_count):
                slen = struct.unpack_from("<I", buf, pos)[0]; pos += 4
                subnames.append(buf[pos:pos+slen].decode("utf-8", errors="replace"))
                pos += slen + ((4 - (slen % 4)) % 4)
            prefix = "/" if (np_flags & 1) else ""
            path = prefix + "/".join(names)
            if subnames:
                path += ":" + ":".join(subnames)
            return f'NodePath("{path}")', pos
        else:
            slen = hdr
            s = buf[pos:pos+slen].decode("utf-8", errors="replace")
            pos += slen + ((4 - (slen % 4)) % 4)
            return f'NodePath("{s}")', pos
    elif vtype == 18: # DICTIONARY
        cnt = struct.unpack_from("<I", buf, pos)[0] & 0x7FFFFFFF
        pos += 4
        items = []
        for _ in range(cnt):
            k, pos = read_variant(buf, pos)
            v, pos = read_variant(buf, pos)
            items.append(f"{k}: {v}")
        return "{" + ", ".join(items) + "}", pos
    elif vtype == 19: # ARRAY
        cnt = struct.unpack_from("<I", buf, pos)[0] & 0x7FFFFFFF
        pos += 4
        items = []
        for _ in range(cnt):
            v, pos = read_variant(buf, pos)
            items.append(v)
        return "[" + ", ".join(items) + "]", pos
    elif vtype == 20: # POOL_BYTE_ARRAY
        cnt = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        pos += cnt + ((4 - (cnt % 4)) % 4)
        return f"PoolByteArray(len={cnt})", pos
    elif vtype == 21: # POOL_INT_ARRAY
        cnt = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        vals = struct.unpack_from(f"<{cnt}i", buf, pos); pos += cnt * 4
        return f"PoolIntArray({list(vals)})", pos
    elif vtype == 22: # POOL_REAL_ARRAY
        cnt = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        vals = struct.unpack_from(f"<{cnt}f", buf, pos); pos += cnt * 4
        return f"PoolRealArray({[round(x,4) for x in vals]})", pos
    elif vtype == 23: # POOL_STRING_ARRAY
        cnt = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        items = []
        for _ in range(cnt):
            slen = struct.unpack_from("<I", buf, pos)[0]; pos += 4
            s = buf[pos:pos+slen].decode("utf-8", errors="replace")
            pos += slen + ((4 - (slen % 4)) % 4)
            items.append(s)
        return f"PoolStringArray({items})", pos
    else:
        raise ValueError(f"Unsupported Variant type {vtype} (flags={flags}) at offset {pos-4}")

def decompile_gdc(path):
    with open(path, "rb") as f:
        buf = f.read()
    assert buf[:4] == b"GDSC", f"Bad magic: {buf[:4]}"
    version, id_count, const_count, line_count, token_count = struct.unpack_from("<IIIII", buf, 4)
    pos = 24
    identifiers = []
    for _ in range(id_count):
        slen = struct.unpack_from("<I", buf, pos)[0]
        pos += 4
        raw = bytes(b ^ 0xB6 for b in buf[pos:pos+slen])
        pos += slen
        identifiers.append(raw.rstrip(b"\x00").decode("utf-8", errors="replace"))
    constants = []
    for _ in range(const_count):
        c, pos = read_variant(buf, pos)
        constants.append(c)
    # skip line map
    pos += line_count * 8
    out = []
    i = 0
    while i < token_count:
        b0 = buf[pos]
        if b0 & 0x80:
            word = struct.unpack_from("<I", buf, pos)[0]
            pos += 4
            tok_id = word & 0x7F
            data = word >> 8
        else:
            tok_id = b0
            pos += 1
            data = 0
        i += 1
        tname = TOKENS_GODOT3[tok_id] if tok_id < len(TOKENS_GODOT3) else f"TOK_{tok_id}"
        if tname == "EOF":
            break
        elif tname == "NEWLINE":
            out.append("\n" + "\t" * data)
        elif tname == "IDENTIFIER":
            out.append(identifiers[data] if data < len(identifiers) else f"ID_{data}")
        elif tname == "CONSTANT":
            out.append(constants[data] if data < len(constants) else f"CONST_{data}")
        elif tname == "BUILT_IN_TYPE":
            out.append(BUILTIN_TYPES[data] if data < len(BUILTIN_TYPES) else f"TYPE_{data}")
        elif tname == "BUILT_IN_FUNC":
            out.append(BUILTIN_FUNCS_3X[data] if data < len(BUILTIN_FUNCS_3X) else f"FUNC_{data}")
        elif tname in TOKEN_TEXT:
            out.append(TOKEN_TEXT[tname])
        else:
            out.append(f"/*{tname}:{data}*/")
    return "".join(out)

def decode_ecfg(path):
    with open(path, "rb") as f:
        buf = f.read()
    assert buf[:4] == b"ECFG"
    count = struct.unpack_from("<I", buf, 4)[0]
    pos = 8
    entries = []
    for _ in range(count):
        klen = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        key = buf[pos:pos+klen].decode("utf-8", errors="replace"); pos += klen
        vlen = struct.unpack_from("<I", buf, pos)[0]; pos += 4
        vbuf = buf[pos:pos+vlen]; pos += vlen
        try:
            val, _ = read_variant(vbuf, 0)
        except Exception as e:
            val = f"<unparsed len={vlen}: {e}>"
        entries.append((key, val))
    return entries

if __name__ == "__main__":
    root = sys.argv[1]
    ok = 0
    fail = []
    for dirpath, _, filenames in os.walk(root):
        for fn in filenames:
            fp = os.path.join(dirpath, fn)
            if fn.endswith(".gdc"):
                try:
                    code = decompile_gdc(fp)
                    with open(fp[:-4] + ".gd.txt", "w", encoding="utf-8") as wf:
                        wf.write(code)
                    ok += 1
                except Exception as e:
                    fail.append((fp, str(e)))
            elif fn == "project.binary":
                entries = decode_ecfg(fp)
                with open(fp + ".txt", "w", encoding="utf-8") as wf:
                    for k, v in entries:
                        wf.write(f"{k} = {v}\n")
                print(f"Decoded project.binary: {len(entries)} entries")
    print(f"Decompiled {ok} .gdc files, {len(fail)} failures")
    for fp, e in fail[:10]:
        print("  FAIL:", fp, e)
