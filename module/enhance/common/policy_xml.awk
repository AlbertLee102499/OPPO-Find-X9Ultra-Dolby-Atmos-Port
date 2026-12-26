# Shared, conservative parser for the supported ColorOS policy XML format.
# Keep the original document and insert at token boundaries; never rebuild OEM fields.
BEGIN {
    pieces = 0;
    if (mode == "") mode = "patch";
    if (model == "") model = "com.tencent.qqmusic";
    if (mode != "version") {
        n = split(packages, raw_packages, /[[:space:]]+/);
        for (i = 1; i <= n; i++) {
            p = raw_packages[i];
            if (p == "") continue;
            if (p !~ /^[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)+$/) {
                fail("invalid package: " p);
                break;
            }
            if (!package_seen[p]++) package_list[++package_count] = p;
        }
        if (!package_count) fail("no packages configured");
    }
}
# Dolby port: the document is kept as the pieces between "<" characters, piece[0] "<" piece[1] "<" piece[2] ...
# One long string made every index/substr walk the whole file; with the phone's own awk that took minutes for the
# 200 KB policy and held up the boot. Every token starts at a "<", so insertions happen in front of a piece.
{
    n = split($0, part, "<");
    piece[pieces] = piece[pieces] (n ? part[1] : "");
    for (i = 2; i <= n; i++) piece[++pieces] = part[i];
    piece[pieces] = piece[pieces] "\n";
}

function fail(message) {
    if (!failed) print "policy XML: " message > "/dev/stderr";
    failed = 1;
    return 0;
}

function trim(value) {
    sub(/^[[:space:]]+/, "", value);
    sub(/[[:space:]]+$/, "", value);
    return value;
}

function entities_ok(value,    pos, tail) {
    while ((pos = index(value, "&")) > 0) {
        tail = substr(value, pos);
        if (!match(tail, /^&(amp|lt|gt|quot|apos|#[0-9]+|#x[0-9A-Fa-f]+);/)) return 0;
        value = substr(tail, RLENGTH + 1);
    }
    return 1;
}

# The text of the document between two places: from character "from" of piece "first" up to the "<" of piece "last".
function span(first, from, last,    i, result) {
    result = substr(piece[first], from);
    for (i = first + 1; i < last; i++) result = result "<" piece[i];
    return result;
}

# Skips a comment or the like that starts in piece "at" and leaves what follows it in "rest".
# Returns the piece in which it ends, or -1.
function skip_to(at, from, stop, no_dashes,    text, pos) {
    text = substr(piece[at], from);
    while (!(pos = index(text, stop))) {
        if (no_dashes && index(text, "--")) return -1;
        if (at >= pieces) return -1;
        text = piece[++at];
    }
    if (no_dashes && index(substr(text, 1, pos - 1), "--")) return -1;
    rest = substr(text, pos + length(stop));
    return at;
}

function attributes_ok(value,    attr, quote, pos, content, key) {
    for (key in attribute_seen) delete attribute_seen[key];
    while (trim(value) != "") {
        if (value !~ /^[[:space:]]/) return 0;
        value = trim(value);
        if (!match(value, /^[A-Za-z_][A-Za-z0-9_.:-]*/)) return 0;
        attr = substr(value, 1, RLENGTH);
        if (attribute_seen[attr]++) return 0;
        value = trim(substr(value, RLENGTH + 1));
        if (substr(value, 1, 1) != "=") return 0;
        value = trim(substr(value, 2));
        quote = substr(value, 1, 1);
        if (quote != "\"" && quote != "'") return 0;
        value = substr(value, 2);
        pos = index(value, quote);
        if (!pos) return 0;
        content = substr(value, 1, pos - 1);
        if (index(content, "<") || !entities_ok(content)) return 0;
        value = substr(value, pos + 1);
    }
    return 1;
}

function parse_document(    at, end, body, name, empty) {
    rest = piece[0];
    for (at = 0; ; ) {
        if ((!depth && trim(rest) != "") || !entities_ok(rest)) return fail("invalid text outside a tag");
        if (++at > pieces) break;
        if (substr(piece[at], 1, 3) == "!--") {
            if ((at = skip_to(at, 4, "-->", 1)) < 0) return fail("invalid or unterminated comment");
            continue;
        }
        if (substr(piece[at], 1, 8) == "![CDATA[") {
            if (!depth) return fail("CDATA outside root");
            if ((at = skip_to(at, 9, "]]>", 0)) < 0) return fail("unterminated CDATA");
            continue;
        }
        if (substr(piece[at], 1, 1) == "?") {
            if ((at = skip_to(at, 2, "?>", 0)) < 0) return fail("unterminated processing instruction");
            continue;
        }
        if (substr(piece[at], 1, 1) == "!") return fail("unsupported declaration");
        # Up to the first ">" outside quotes; a "<" inside quotes is not allowed anyway.
        if (!match(piece[at], /^([^"'>]|"[^"]*"|'[^']*')*>/)) return fail("unterminated tag");
        end = RLENGTH;
        body = substr(piece[at], 1, end - 1);
        rest = substr(piece[at], end + 1);
        if (substr(body, 1, 1) == "/") {
            name = trim(substr(body, 2));
            if (name !~ /^[A-Za-z_][A-Za-z0-9_.:-]*$/ || !depth || stack[depth] != name) return fail("mismatched closing tag: " name);
            policy_close(name, depth, opened[depth], open_end[depth], at, end);
            if (failed) return 0;
            if (depth == 1) { root_closed++; root_close = at; }
            delete stack[depth]; delete opened[depth]; delete open_end[depth];
            depth--;
        } else {
            empty = body ~ /\/[[:space:]]*$/;
            if (empty) sub(/\/[[:space:]]*$/, "", body);
            if (!match(body, /^[A-Za-z_][A-Za-z0-9_.:-]*/)) return fail("invalid opening tag");
            name = substr(body, 1, RLENGTH);
            if (!attributes_ok(substr(body, RLENGTH + 1))) return fail("invalid attributes in " name);
            depth++;
            if (depth == 1 && (++root_seen != 1 || name != "filter-conf")) return fail("expected one filter-conf root");
            stack[depth] = name; opened[depth] = at; open_end[depth] = end;
            policy_open(name, depth);
            if (empty) {
                policy_close(name, depth, at, end, at, end);
                if (depth == 1) { root_closed++; root_close = at; }
                delete stack[depth]; delete opened[depth]; delete open_end[depth];
                depth--;
            }
        }
    }
    if (depth || root_seen != 1 || root_closed != 1) return fail("incomplete XML document");
    if (version_count != 1 || version !~ /^[0-9]+$/ || version + 0 <= 0 || version + 0 > 2147483647) return fail("expected one positive integer version");
    return !failed;
}

function policy_open(name, level) {
    if (level == 2) {
        section_id++;
        last_name = "";
        if (kind == "meta_audio" && name == "MetaAudioItem") {
            item_name = ""; item_names = 0;
        }
    }
}

function add_insertion(at, value) {
    if (value != "") insertion[at] = insertion[at] value;
}

# The element: opening tag in piece "first" up to character opening_end, closing tag in piece "last" up to "end".
function policy_close(name, level, first, opening_end, last, end,    value, raw, j, pkg, addition) {
    value = "";
    if (last > first && ((level == 2 && name == "version") || (level == 3 && name == "name"))) value = trim(span(first, opening_end + 1, last));
    if (level == 2 && name == "version") { version_count++; version = value; }
    if (mode == "version") return;
    if (kind == "multimedia") {
        if (level == 3 && name == "name") {
            last_name = value;
            existing[section_id SUBSEP value] = 1;
            if (value == model) model_seen[section_id] = 1;
        }
        if (level == 3 && name == "attribute" && last_name == model) {
            raw = "<" (last > first ? span(first, 1, last) "<" : "") substr(piece[last], 1, end);
            if (template[section_id] != "" && template[section_id] != raw) { fail("ambiguous attributes of " model); return; }
            template[section_id] = raw;
        }
        if (level == 2 && model_seen[section_id]) {
            if (template[section_id] == "") { fail("attribute of " model " missing in " name); return; }
            template_count++;
            # The user decides about this one, see stereo_spatial.awk.
            if (name == "spatializer-whitelist") return;
            # An exception made for NetEase alone: its songs are mixed even before enough of them has arrived.
            if (name == "force-mix-whitelist") return;
            # Settings for the processes of the model app itself mean nothing for another app.
            if (index(template[section_id], model)) return;
            addition = "";
            for (j = 1; j <= package_count; j++) {
                pkg = package_list[j];
                if (!existing[section_id SUBSEP pkg]) addition = addition "\n        <name>" pkg "</name>\n        " template[section_id] "\n";
            }
            add_insertion(last, addition);
        }
    } else if (kind == "meta_audio") {
        if (level == 3 && name == "name" && stack[2] == "MetaAudioItem") {
            item_names++; item_name = value;
            item_name_first = first; item_name_from = opening_end; item_name_last = last;
        }
        if (level == 2 && name == "MetaAudioItem") {
            if (item_names != 1) { fail("MetaAudioItem must have one name"); return; }
            meta_existing[item_name] = 1;
            if (item_name == model && !meta_found) {
                meta_found = 1;
                meta_before = "<" span(first, 1, item_name_first) "<" substr(piece[item_name_first], 1, item_name_from);
                meta_after = "<" span(item_name_last, 1, last) "<" substr(piece[last], 1, end);
            }
        }
    } else fail("unknown policy kind");
}

function finish_patch(    j, pkg, addition) {
    if (kind == "multimedia") {
        if (!template_count) { missing = 1; return fail(model " not found"); }
    } else if (kind == "meta_audio") {
        if (!meta_found) { missing = 1; return fail(model " not found"); }
        addition = "";
        for (j = 1; j <= package_count; j++) {
            pkg = package_list[j];
            if (meta_existing[pkg]) continue;
            addition = addition "\n    " meta_before pkg meta_after "\n";
        }
        add_insertion(root_close, addition);
    }
    return !failed;
}

END {
    if (failed || !parse_document()) exit 1;
    if (mode == "version") { print version; exit 0; }
    if (!finish_patch()) exit missing ? 3 : 1;
    printf "%s", piece[0];
    for (i = 1; i <= pieces; i++) printf "%s<%s", insertion[i], piece[i];
}
