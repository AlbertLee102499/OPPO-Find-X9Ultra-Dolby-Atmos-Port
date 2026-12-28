# Leaves the entries of the apps in packages out of Meta_Audio_Policy.xml. Holographic audio handles the
# stereo songs of the apps in it and lets those of all others pass, so an app without spatial audio for stereo
# songs is not there.
# policy_xml.awk has added every app; policy.sh passes an app of the system's own policy only when the user
# switched off its spatial audio.
# Dolby port: with models (apps), the file is given twice; every app with the same scene as one of them is left out too.
BEGIN {
    n = split(packages, list, " "); for (i = 1; i <= n; i++) drop[list[i]] = 1;
    learn = split(models, list, " "); for (i = 1; i <= learn; i++) model[list[i]] = 1;
}
learn && FNR == 1 && NR > 1 { learn = 0; if (inside) { bad = 1; exit 1; } }
{ line = $0 "\n"; while (line != "") line = step(line); }

function put(text) { if (!learn) printf "%s", text; }

# The value of a field of the item, or nothing
function field(name,    value) {
    value = block;
    if (!sub("^.*<" name ">[ \t\r\n]*", "", value)) return "";
    sub("[ \t\r\n]*</" name ">.*$", "", value);
    return value;
}

function step(line,    at, scene) {
    if (!inside) {
        if (!(at = index(line, "<MetaAudioItem>"))) { put(line); return ""; }
        put(substr(line, 1, at - 1));
        inside = 1; block = "";
        line = substr(line, at);
    }
    if (!(at = index(line, "</MetaAudioItem>"))) { block = block line; return ""; }
    at += length("</MetaAudioItem>");
    block = block substr(line, 1, at - 1);
    inside = 0;
    if (learn) {
        scene = field("scene");
        # 0 is what an app without an entry gets
        if ((field("name") in model) && scene ~ /^[1-9][0-9]*$/) music[scene] = 1;
    } else if (!(field("name") in drop) && !(field("scene") in music)) put(block);
    return substr(line, at);
}

END { if (inside || bad || learn) exit 1; }
