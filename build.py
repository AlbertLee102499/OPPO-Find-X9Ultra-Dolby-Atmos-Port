# 从原模块压缩包生成 Find X9 Ultra 的模块包，放在 dist/。用法：python3 build.py
import hashlib, os, re, shutil, struct, sys, zipfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, 'patch'))
sys.dont_write_bytecode = True
import patch_libs
SRC = os.path.join(HERE, '一加13官方c17103杜比全景+解码器_KSU_1.zip')
SRC_SHA = '6a3af66bb7e6a013d1feb50f9495186587e403e641ee98c4b7daa06c6b6eb86d'
MOD = os.path.join(HERE, 'module')
DIST = os.path.join(HERE, 'dist')
STOCK = {  # 2026-12-02 从 PJZ110_17.0.1.202(CN01) 读到的原文件校验值
    '/system_ext/etc/vintf/manifest.xml': '9e43a7c680edb0fb0da3fbe18ae72ccc77ecf7b189e319bb777fe339ba40d9ee',
    '/vendor/etc/vintf/manifest/android.hardware.drm-service.clearkey.xml': '61d138658fc2deed1ae0913b20ddb94414a60101ce0bbbbd2e63ab994fe9983a',
    '/odm/etc/audio_effects_config.xml': '52118a780a5cec614e1d806d6305d7fbceb6d45d723b14971437ad755251c290',
}
VINTF = [
    ('vintf/system_ext.xml', 'early/vintf/system_ext/etc/vintf/manifest.xml', '/system_ext/etc/vintf/manifest.xml', 'u:object_r:system_file:s0'),
    ('vintf/clearkey.xml', 'early/vintf/vendor/etc/vintf/manifest/android.hardware.drm-service.clearkey.xml', '/vendor/etc/vintf/manifest/android.hardware.drm-service.clearkey.xml', 'u:object_r:vendor_configs_file:s0'),
]
PLAYER = os.path.join(HERE, 'stock', 'liboplusmediaplayerservice.so')  # 手机原文件，只用来核对，不进包
PLAYER_SHA = 'a5ecaec1d3215f08ed62989806ba81c3562b504f6b359fb8d82ee31a0f67ac1c'
PLAYER_FIX = [  # 位置、原指令、跳到哪里：把“相等才跳”改成“一定跳”
    (0x1b454, '00030034', 0x1b4b4),  # 创建解码器前的判断
    (0x1bdfc, 'e0040034', 0x1be98),  # 通知应用“不支持 AC3”前的判断
]
# 系统播放器 /system/lib64/libmediaplayerservice.so：每个系统版本一份手机原文件（只用来核对，不进包）、一张指令表。
# 补丁代码只有一份（nuplayer.S）：各版都放在代码段末尾空白处，那里到 property_get_int32 的距离各版相同，
# 编出来的字节也就相同。nuplayer_rows 逐版核对：空白处全 0、bl 正好落在该版的 property_get_int32、
# 调用处在 NuPlayer::instantiateDecoder 里且正是下面这条指令。
# PMA120（Find X9 Ultra）的这两个版本和 PJZ110 逐字节相同（已核对校验值），补丁原样适用。
NUPLAYER_CODE = os.path.join(HERE, 'patch', 'out', 'nuplayer.bin')   # 由 patch/build_hook.sh 编译
NUPLAYER_CODE_SHA = '6e8221188b8ad4213540aa121120a9f838e6bf9c708d6333fffd22a6b17a5533'
NUPLAYER = [  # 系统版本、stock/ 里的文件、校验值、代码段位置、补丁放哪（第一版与 nuplayer.ld 一致）、调用处
    ('17.0.1.202', 'libmediaplayerservice.so', 'd451f3702175cbc4ca218b00e54042cedbacaf7860437900fbc2ca7659d3bcc0', 0x7b000, 0x17e580, 0xd62d8),
    ('17.0.2.300', 'libmediaplayerservice-17.0.2.300.so', '2a011098a45b08ef2a9781275e736b436b6535d2d125fc7c64db5da7ee5a0b98', 0x7c000, 0x17f760, 0xd74b0),
]
NUPLAYER_OLD = '68074939'   # ldrb w8, [x27, #0x241]：读“空间音频已打开”，改成调用上面那段
NUPLAYER_FUNC = '_ZN7android8NuPlayer18instantiateDecoderEbPNS_2spINS0_11DecoderBaseEEEb'
HOOK = os.path.join(HERE, 'patch', 'out', 'hook.bin')  # 这三个由 patch/build_hook.sh 编译
HOOK_DMS = os.path.join(HERE, 'patch', 'out', 'hook_dms.bin')
HOOK_SWDAP = os.path.join(HERE, 'patch', 'out', 'swdap.bin')
AC4DEC = 'system/system_ext/lib64/dolbyaidl/libcodec2_soft_ac4dec_dolby.so'
AC4DEC_SHA = '356ed05e5352d1af9c134ccfa88d6c6b19e3a1a75a1ebb50535d4b2ba96f65dc'
# AC4 解码器里两个函数和 E-AC3 解码器同名，服务先加载 E-AC3，AC4 就调到了 E-AC3 的那个：
# E-AC3 的初始化按大得多的结构写，越界写坏旁边的参数表，解码服务随后崩溃。改成直接调自己的。
AC4DEC_FIX = [  # 位置、原指令（bl 到外部调用表）、改成直接 bl 到本库里的函数
    (0x2cf3cc, '89340094', 0x2d1470),  # initexecparams
    (0x2cf4f0, '50340094', 0x2d1400),  # displaybanner
]
# AC4 输出多声道 / 7.1.4（patch/hook_ac4.c），config.conf 的 AC4_MC 控制；属性 debug.mio.dolby.ac4mc 没设时和原来完全一样。
AC4_HOOK = os.path.join(HERE, 'patch', 'out', 'hook_ac4.bin')
AC4_HOOK_SHA = 'b4596d154b99027c561294fb2b24041cce22e704b3534abfe64f2cba67a92b38'
AC4_HOOK_AT = 0x2e25c0     # 代码段末尾空白处（与 hook_ac4.ld 一致），开头是 8 条跳转的入口表
AC4_QUERY_MEM = 0x2dc6c0   # dlb_ac4dec_v2_query_mem 的外部调用表
AC4_MC = [  # 位置、原指令、改成 b/bl 到入口表第几条
    (0x2d017c, '51310094', 'bl', 0),   # ac4dec_wrapper_query_memory：bl dlb_ac4dec_v2_query_mem
    (0x2d04e0, '78300094', 'bl', 4),   # ac4dec_wrapper_open：bl dlb_ac4dec_v2_query_mem
    (0x2d0af8, '237968b8', 'bl', 8),   # ac4dec_wrapper_decode：ldr w3, [x9, x8, lsl #2]（按环绕模式查输出方式）
    (0x2cf234, '40008052', 'b', 12),   # Ac4DynamicConfig 虚表 0x78：mov w0, #2
    (0x2d2514, '00013fd6', 'bl', 16),  # C2SoftAc4Dec::process 每解一帧前：blr x8（虚表 0x98 setPCMOutConfig）；播放中换声道
    (0x2d0dd8, '562e0094', 'bl', 20),  # ac4dec_wrapper_decode：bl dlb_ac4dec_v2_decode@plt（12 声道对象渲染）
    (0x2cfeec, 'b1310094', 'bl', 24),  # Ac4DecClient::ac4dec_process：bl processac4output@plt（12 声道直出与淡入）
    (0x2d4578, 'a003993c', 'bl', 28),  # C2SoftAc4Dec::IntfImpl：stur q0, [x29, #-0x70]（放宽声道上限到 12）
]
AC4_PC_CTX = (0x2d2508, '880240f9e00314aa084d40f9')   # 前面三条：ldr x8, [x20]；mov x0, x20；ldr x8, [x8, #0x98]
# 输出缓冲 64 KB：原来剩不到 8921 字节就停（双声道一帧），改成剩不到 53521 字节就停（12 声道 2230 个采样）
AC4_ROOM = (0x2d24f8, '095b8492', '09229a92')   # mov x9, #-0x22d9 -> mov x9, #-0xd111
# 原库的客户端只按 2 声道留了地方，多声道时会写坏内存（实测 8 声道时解码服务因“栈被破坏”崩溃）：
#   ac4dec_open 给“每个声道一个指针”的表只分配 16 字节（2 个），包装层会按声道数写满 -> 改成 128 字节（16 个，够 12 声道）；
#   processac4output 在栈上也只留 2 个指针的位置 -> 栈帧加大 0x40，指针表挪到新加的地方。双声道时只是多占一点内存。
AC4_CLIENT_FIX = [  # 位置、原指令、新指令
    (0x2cf548, '01028052', '01108052'),   # mov w1, #0x10 -> #0x80（calloc 的大小）
    (0x2cf684, 'ff8301d1', 'ff8302d1'),   # sub sp, sp, #0x60 -> #0xa0
    (0x2cfa08, 'ff830191', 'ff830291'),   # add sp, sp, #0x60 -> #0xa0
    (0x2cf728, 'ed230091', 'ed830191'),   # add x13, sp, #0x8 -> #0x60
    (0x2cf72c, 'ffff00a9', 'ff7f06a9'),   # stp xzr, xzr, [sp, #0x8] -> [sp, #0x60]
    (0x2cf738, 'ea230091', 'ea830191'),   # add x10, sp, #0x8 -> #0x60
    (0x2cf7b4, 'ec230091', 'ec830191'),   # add x12, sp, #0x8 -> #0x60
]
# 外层每解完一帧都会问核心“这路输入节目是哪一种”（dlb_ac4dec_v2_get_input_presentation_channel_config）：
#   0 = 对象内容（A-JOC），8 = IMS，10 = 带全景声内容的 IMS，其它 = 普通声道。
# 原来只把它记成“是不是 IMS/对象”（是 1、不是 0，初值 1），变了才打一行 "channel_config(0x%x) in dlb_ac4dec_v2_decode"，
# 所以 IMS 和 A-JOC 一开始不打、互相切换也不打。改成记“种类 + 2”（2 / 10 / 12，普通声道仍是 0）：
# 每个解码器的第一帧、以及中途换了种类，都会打这一行，后台小程序据此认 AC4 IMS / A-JOC（不用读文件头）。
# 这个值后面只按“零 / 非零”用（决定要不要关 IEQ），含义不变；多出来的只是 IMS/对象内容在第 2 帧把同样的设置再设一遍
# （普通声道内容原来就是这样），tests/ac4core 在真机上逐样本比对过，解码结果一字节不差。
AC4_KIND_LOG = (0x2d0e30, '35008052', '75080011')   # mov w21, #1 -> add w21, w3, #2
# E-AC3 解码器（patch/hook_ddp.S）：播放器要了多声道、但没有耳机空间音频来接时，当作没要，按当前设备输出 2 声道。
DDPDEC = 'system/system_ext/lib64/dolbyaidl/libcodec2_soft_ddpdec_dolby.so'
DDPDEC_SHA = 'a956f10412873a533192c97623a166cdb906a242030cd57ce38d37caaec550a1'
DDP_HOOK = os.path.join(HERE, 'patch', 'out', 'hook_ddp.bin')
DDP_HOOK_SHA = 'd6ea9891940eb2eaa245ac76eda68eef77c2ffafa954789b146db008021be298'
DDP_HOOK_AT = 0x2c0160     # 代码段末尾空白处（与 hook_ddp.ld 一致）
DDP_MAX = [  # 两处调用 setMaxOutChannelCount（虚表 0xa8）的位置和连同前面几条的原指令；只把最后的 blr x8 改成 bl
    (0x2ac4b0, '60d640f9' '080040f9' '085540f9' '00013fd6'),              # initDecoder
    (0x2acb78, '96ca01b9' 'e103162a' '080040f9' '085540f9' '00013fd6'),   # process：播放中改了这个数
]
PATCHED = {  # 打完补丁后应有的校验值，见 patch/patch_libs.py
    patch_libs.AIDL: '4ea073f978f64c61e6cc0fad5ae16111c1eb905812cd291599a5c4a177dca5e9',    # 换设备时转告杜比音效核心
    patch_libs.SWDAP: 'd7d4892c94eb86bf1c6dd9cf834ed878a4a458277064d280376013456d46e355',   # 杜比音效核心自带的内存错误（播放 7.1.4 时音频服务崩溃）
    patch_libs.DMSHAL: '53b86a55f9a43dd7fdf0cdf4441db5746d7e7102a2bba1e1b97f74fe8b320e04',  # 解码器问设备时，答案从 HIDL 管理服务取；空间音频在处理双声道时不加环绕
    DDPDEC: '1f8b6b678fb13c3156d94945d997266360a71adc29b9eb8beea63e5d38177960',  # 没有耳机空间音频时忽略播放器的多声道要求，输出 2 声道并按设备做环绕（见 patch/hook_ddp.S）
    AC4DEC: '2b22e8c322b8c7994571e97ab1b842e4e8555d47ab79bc6b77742ebd6ddee072',  # AC4 调自己的初始化函数；支持 5.1 及 7.1.4（12 声道对象渲染）；AC4_IMS 开关；仅对 IMS 生效的实时 Q28 Biquad 调音（debug.mio.dolby.ac4tune=1..3）；每个解码器第一帧和换种类时打出核心报告的节目类型（见 AC4_KIND_LOG）
}
# NoMount 给新建的目录不会更新上级目录的链接数，检测软件能据此看出 /system_ext/lib64 和 /vendor/etc 被改过。
# 所以不再新建目录：解码器的库直接放进 /system_ext/lib64（PJZ110 上没有同名文件），
# /vendor/etc/dolby 不再放，改读 /odm/etc/dolby 里同一份配置（原系统就有这个目录）。
# 杜比 App 同理：不再新建 LunarisDolby 目录，APK 直接放进 /system_ext/priv-app。
# 用 build_app.py 生成的版本（加了“通知显示音频信息”），签名是 app/sign 里的。
APP = os.path.join(HERE, 'app', 'out')
APK_OLD, APK_NEW = 'system/system_ext/priv-app/LunarisDolby/LunarisDolby.apk', 'system/system_ext/priv-app/LunarisDolby.apk'
HELPER = ('audioinfo', 'atmosprobe', 'quiet.dex', 'spk.dex')
LIBDIR_OLD, LIBDIR_NEW = 'system/system_ext/lib64/dolbyaidl/', 'system/system_ext/lib64/'
VENDOR_DAX, ODM_DAX = 'system/vendor/etc/dolby/dax-default.xml', 'system/odm/etc/dolby/dax-default.xml'
RUNPATH_OLD, RUNPATH_NEW = b'$ORIGIN/../../lib64/dolbyaidl', b'$ORIGIN/../../lib64'
DAX_OLD, DAX_NEW = b'/vendor/etc/dolby', b'/odm/etc////dolby'  # 长度相同；多个斜杠等于一个
TEXT_FIX = {  # 包内原路径：(改哪种, 应有几处, 改完的校验值)
    'system/system_ext/bin/hw/dolbycodecservice': ('runpath', 1, 'f0751347b8a7c6dcf7d17ea7bfc2b4e1759b9c1c02ac47dd9ee0dda32d264343'),
    'system/system_ext/bin/hw/vendor.dolby.dms.service': ('runpath', 1, '1f8d6f4f90c820327a87a906c4d2b86448a05a5daa9a14be404c502f901df931'),
    'system/system_ext/lib64/dolbyaidl/libdlbdsservice_dolby.so': ('dax', 3, '993544ed40b0bc408a78c586cef6d8b3bdb1f0919dbaa7021367cfd4df32668d'),
    'system/vendor/lib64/libdlbdsservice.so': ('dax', 1, 'ba8834d7cfe0e1daf1a6a67d704bea841de83b544979d9639b9b9ca7334f73fb'),
}
DROP = ('system/vendor/lib64/dolbyaidl/', 'system/vendor/etc/audio/', VENDOR_DAX)
CODECS = 'system/vendor/etc/media_codecs_c2_audio.xml'
# /vendor/etc 里也不能多出文件名：NoMount 开着“屏蔽隔离进程”时，隔离进程看不到新增的文件，检测软件比较两边的文件名就能发现。
# 所以杜比解码器并进原厂就有的这份清单。各份主清单（media_codecs*.xml）都引用它，而且就在 media_codecs_c2_audio.xml 前面，解码器的先后不变。
CODECS_NEW = 'system/vendor/etc/media_codecs_vendor_audio.xml'
CODECS_STOCK_SHA = '7243761f12b860cd9edc37295f3f3452d159e11249baab8525e59f65f5e392dc'  # 17.0.2.300 的原文件
CODECS_STOCK = '''<?xml version="1.0" encoding="utf-8" ?>
<!-- Copyright (C) 2015-2021 The Linux Foundation. All rights reserved.
     Not a contribution.
     Copyright (C) 2012 The Android Open Source Project

     Licensed under the Apache License, Version 2.0 (the "License");
     you may not use this file except in compliance with the License.
     You may obtain a copy of the License at

          http://www.apache.org/licenses/LICENSE-2.0

     Unless required by applicable law or agreed to in writing, software
     distributed under the License is distributed on an "AS IS" BASIS,
     WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
     See the License for the specific language governing permissions and
     limitations under the License.
-->
<Included>
    <Decoders>
        <MediaCodec name="OMX.google.opus.decoder" type="audio/opus" update="true" rank="100"/>
        <!-- SimpleOMXComponet based software decoder-->
    </Decoders>
</Included>
'''
sha = lambda b: hashlib.sha256(b).hexdigest()

# PMA120：音效配置用手机原文件，只加杜比 DAP 一个库、一个效果，其余（含 OPLUS 空间音频）原样保留
ODM_FX = 'system/odm/etc/audio_effects_config.xml'
PRIVAPP_XML = 'system/system_ext/etc/permissions/privapp-permissions-dolby.xml'
PRIVAPP_XML_BODY = b'''<?xml version="1.0" encoding="utf-8"?>
<permissions>
    <privapp-permissions package="org.lunaris.dolby">
        <permission name="android.permission.PACKAGE_USAGE_STATS"/>
        <permission name="android.permission.MODIFY_DEFAULT_AUDIO_EFFECTS"/>
    </privapp-permissions>
</permissions>
'''
SKU_FX = 'system/vendor/etc/audio/sku_canoe/audio_effects_config.xml'
EFFECTS_PREV = '447135e6b915e6b4191e3869cf49a4bbe558fe838b94e7a8174383db02bcb2fd'   # 1.3.1～1.4.0 移植版（只加杜比 DAP）
SKU_PREV = '43525f3270e0898d653351d2803d7c57ad0482078a08b60e434b0ff64d61a7ab'
SKU_STOCK = os.path.join(HERE, 'stock', 'sku_canoe_audio_effects_config.xml')
DAP_LIB = '        <library name="dolby_dap_lab" path="libswdapaidl.so"/>\n'
DAP_FX = '        <effect name="dap" library="dolby_dap_lab" uuid="9d4921da-8225-4f29-aefa-39537a04bcaa" type="46d279d9-9be7-453d-9d7c-ef937f675587"/>\n'
# 1.5.0 游戏杜比音效（DAP_game，见 atmosgame.sh 档位 3）：和原作者加的一样，一个库、一个效果
GDP_LIB = '        <library name="dolby_gamedap" path="libswgdpaidl.so" />\n'
GDP_FX = '        <effect name="gamedap" library="dolby_gamedap" uuid="3783c334-d3a0-4d13-874f-0032e5fb80e2" type="12ea851f-0e12-4bde-a5e5-71f5651e9f96" />\n'

# 双声道也进手机自带的空间音频（头部追踪）：OPLUS 空间音频库报给系统的声道列表里，
# 把 5.1.2 换成双声道。位置在 OplusSpatializerImpl::getParameterSpecific，
# 原指令 sub x9, x25, #0x600（得到 5.1.2）改成 mov x9, #0x300000003（layoutMask 双声道）。
SPAT_LIB = 'system/odm/lib64/soundfx/libOplusSpatializerAidl.so'
SPAT_STOCK_FILE = os.path.join(HERE, 'stock', 'libOplusSpatializerAidl.so')
SPAT_STOCK_SHA = '4aa7cd3a7fae520a2bde18d48ab092e4d72a23eec3bb6e419e23278cf9dc0fb7'
SPAT_OURS_SHA = '16715a0f0049afe662c663809ae3a791333de72d34610036268f46c081aec81c'
SPAT_AT, SPAT_OLD, SPAT_NEW = 0x10c0c4, bytes.fromhex('290318d1'), bytes.fromhex('e90700b2')

def stereo_spat(lib):
    assert sha(lib) == SPAT_STOCK_SHA, '手机原空间音频库不对'
    assert lib[SPAT_AT:SPAT_AT + 4] == SPAT_OLD and lib.count(SPAT_OLD) == 1
    lib = lib[:SPAT_AT] + SPAT_NEW + lib[SPAT_AT + 4:]
    assert sha(lib) == SPAT_OURS_SHA
    return lib

def dolbyize(xml):
    import xml.etree.ElementTree as ET
    assert '9d4921da' not in xml and 'libswdapaidl' not in xml, '原文件里已有杜比，不是原厂文件'
    assert xml.count('</libraries>') == 1 and xml.count('</effects>') == 1
    assert '3783c334' not in xml and 'libswgdpaidl' not in xml
    xml = xml.replace('    </libraries>', DAP_LIB + GDP_LIB + '    </libraries>').replace('    </effects>', DAP_FX + GDP_FX + '    </effects>')
    assert xml.count('libswdapaidl.so') == 1 and xml.count('9d4921da') == 1
    assert xml.count('libswgdpaidl.so') == 1 and xml.count('3783c334') == 1
    ET.fromstring(xml.encode())
    return xml

# 游戏杜比（GameDAP，官方路线，见 module/atmosgame.sh 档位 3）：
# 一加 11 这类官方杜比机上，游戏的 5.1.2 由 AudioFlinger 交给杜比的“游戏音效”（DAP_game）渲染成双声道。
# 需要三个原厂文件（不在原压缩包里，放在 stock/gamedap/，不进 git）：
GAMEDAP = os.path.join(HERE, 'stock', 'gamedap')
GAMEDAP_IN = {  # 文件名：(校验值, 包内位置或 None, 标签)
    # 杜比游戏音效核心，来自 hardware_dolby_OP13/proprietary/vendor/lib64/soundfx/libswgamedap.so
    'libswgamedap.so': ('fc13739ce7a61e811d64e7f3c600456605e42e3cebfab64d5a4ab8679cb34302', 'system/vendor/lib64/soundfx/libswgdp.so', 'u:object_r:vendor_file:s0'),
    # 上面那个库要用的参数库，同一来源（vendor/lib64/）；本机 /vendor/lib64 没有同名文件
    'libspatializerparamstorage.so': ('6b839d1793930fed6da6a36c163be1f0e1b24322105af7ae73526c508c4d9b88', 'system/vendor/lib64/libspatializerparamstorage.so', 'u:object_r:vendor_file:s0'),
    # 一加 11（PHB110）/system_ext/lib64/libgameextimpl.so：判断支不支持、在 AudioFlinger 里建游戏音效。
    # 只在档位 3 由 atmosgame.sh 挂上，所以放在 atmosgame/ 里
    'libgameextimpl.so': ('31a368f979d6b36df3241ada2acb27f74bf3a8926910250a948eb34db175754c', 'atmosgame/libgameextimpl.so', None),
}
# 游戏音效的 AIDL 外壳：拿原压缩包里杜比音效的外壳（libswdapaidl.so，没打过补丁的）改出一份
GDP_AIDL = 'system/vendor/lib64/soundfx/libswgdpaidl.so'
GDP_STR = [  # 位置、原字节、新字节（长度相同）
    (0xdcdf, b'/vendor/lib64/soundfx/libswdap.so\0', b'/vendor/lib64/soundfx/libswgdp.so\0'),   # 加载的核心库
    (0x116b0, b'9d4921da-8225-4f29-aefa-39537a04bcaa\0', b'3783c334-d3a0-4d13-874f-0032e5fb80e2\0'),   # 实现 uuid（DAP_game）
    (0x54cf2, b'libswdapaidl.so\0', b'libswgdpaidl.so\0'),   # 自己的库名
]
GDP_HOOK = os.path.join(HERE, 'patch', 'out', 'hook_gdp.bin')   # 8 进 2 出、转告设备，由 patch/build_hook.sh 编译
GDP_HOOK_SHA = '471a5e38a7eb1d42b361d5099298212b58528243cebd5ec4e8da3b1a4d52dd47'
GDP_AT = 0x45240        # 代码段末尾空白处（与 hook_gdp.ld 一致）
GDP_DEVICE = GDP_AT + 0x228   # hook_set_output_device：把当前设备转告杜比游戏音效（和普通杜比音效外壳的补丁 1 同一段代码）
GDP_CALLS = [  # 位置、原指令、跳到补丁里哪里（相对 GDP_AT）、是否 bl
    (0x1b5ec, 0xd10183ff, 0x000, False),   # DolbyDapEffect::effectProcessImpl 开头：整个换掉
    (0x196fc, 0x52800089, 0x1d4, True),    # DolbyDapContext::applyConfig：mov w9,#4 前填好输入、输出声道
    (0x2d8d4, 0xd342fc08, 0x208, True),    # EffectImpl::process：lsr x8,x0,#2（输出能写多少）按声道比换算
]
GDP_SHA = '5ee41264bc45a36744955ee93606d2fdc9b19ffc7f707ca6e7321c85d3519300'
def gamedap_aidl(lib):
    assert sha(lib) == patch_libs.AIDL_SHA
    b = bytearray(lib)
    for at, old, new in GDP_STR:
        assert len(old) == len(new) and b[at:at + len(old)] == old, hex(at)
        b[at:at + len(new)] = new
    hook = open(GDP_HOOK, 'rb').read()
    assert sha(hook) == GDP_HOOK_SHA, '补丁代码和审过的版本不同'
    patch_libs.swap_slot(b, patch_libs.SLOT, patch_libs.OLD_TARGET, GDP_DEVICE)
    patch_libs.put_code(b, GDP_AT, hook)
    for at, old, to, link in GDP_CALLS:
        assert struct.unpack_from('<I', b, at)[0] == old, hex(at)
        struct.pack_into('<I', b, at, (0x94000000 if link else 0x14000000) | (((GDP_AT + to - at) >> 2) & 0x3ffffff))
    b = bytes(b)
    assert sha(b) == GDP_SHA and len(b) == len(lib), sha(b)
    return b

def merge_codecs(xml):
    blocks = re.findall(r'[ \t]*<MediaCodec name="c2\.dolby\..*?</MediaCodec>\n', xml, re.S)
    assert len(blocks) == 2, blocks
    end = '    </Decoders>\n'
    assert sha(CODECS_STOCK.encode()) == CODECS_STOCK_SHA and CODECS_STOCK.count(end) == 1
    return CODECS_STOCK.replace(end, ''.join(blocks) + end)

def player_rows():
    lib = open(PLAYER, 'rb').read()
    assert sha(lib) == PLAYER_SHA, '系统播放器原文件不对'
    t = ''
    for at, old, to in PLAYER_FIX:
        old = bytes.fromhex(old)
        assert lib[at:at + 4] == old, hex(at)
        word = int.from_bytes(old, 'little')  # 必须是 cbz w0，并且跳到同一个地方
        assert word & 0xff00001f == 0x34000000 and at + ((word >> 5) & 0x7ffff) * 4 == to, hex(at)
        new = (0x14000000 | (to - at) // 4).to_bytes(4, 'little')
        t += '%x\t%s\t%s\t%s\n' % (at, old.hex(), new.hex(), ''.join('\\%03o' % b for b in new))
    return t.encode()

def dynsyms(lib):
    """动态符号表：[(名字, 地址, 大小)]，下标就是重定位里的符号号"""
    tags = {t: v for _, t, v in patch_libs.dynamic(lib)}
    strtab = patch_libs.va2off(lib, tags[5])
    sec = next(s for s in patch_libs.sections(lib) if s['n'] == '.dynsym')
    assert sec['addr'] == tags[6]
    out = []
    for o in range(sec['off'], sec['off'] + sec['size'], 24):
        name, _, _, _, value, size = struct.unpack_from('<IBBHQQ', lib, o)
        out.append((lib[strtab + name:lib.index(b'\0', strtab + name)].decode(), value, size))
    return out

def plt_of(lib, name):
    """name 的 PLT 入口地址：按 JUMP_SLOT 重定位找到它的 GOT 格，再找读这一格的 PLT 入口（adrp x16 + ldr x17）"""
    tags = {t: v for _, t, v in patch_libs.dynamic(lib)}
    syms = dynsyms(lib)
    rel = patch_libs.va2off(lib, tags[23])
    got = [r_off for i in range(0, tags[2], 24)
           for r_off, info, _ in [struct.unpack_from('<QQq', lib, rel + i)]
           if info & 0xffffffff == 1026 and syms[info >> 32][0] == name]
    assert len(got) == 1, name
    plt = next(s for s in patch_libs.sections(lib) if s['n'] == '.plt')
    hits = []
    for at in range(plt['addr'], plt['addr'] + plt['size'], 4):
        adrp, ldr = struct.unpack_from('<II', lib, plt['off'] + at - plt['addr'])
        if adrp & 0x9f00001f != 0x90000010 or ldr & 0xffc003ff != 0xf9400211: continue
        page = ((adrp >> 29 & 3 | (adrp >> 5 & 0x7ffff) << 2) << 12)
        page -= (1 << 33) if page & (1 << 32) else 0
        if (at & ~0xfff) + page + (ldr >> 10 & 0xfff) * 8 == got[0]: hits.append(at)
    assert len(hits) == 1, name
    return hits[0]

def nuplayer_rows(ver, f, want, text, put_at, call_at):
    lib = open(os.path.join(HERE, 'stock', f), 'rb').read()
    assert sha(lib) == want, f'系统播放器原文件不对（{ver}）'
    code = open(NUPLAYER_CODE, 'rb').read()
    assert sha(code) == NUPLAYER_CODE_SHA and len(code) % 4 == 0, '补丁代码和审过的版本不同'
    rx = [p for p in patch_libs.phdrs(lib) if p['type'] == 1 and p['flags'] & 1][0]
    nxt = min(p['va'] for p in patch_libs.phdrs(lib) if p['type'] == 1 and p['va'] > rx['va'])
    assert rx['off'] == rx['va'] == text and rx['va'] + rx['fsz'] <= put_at and put_at + len(code) <= nxt, ver
    bl = [i for i in range(0, len(code), 4) if code[i + 3] >> 2 == 0x25]   # 补丁里唯一的 bl：property_get_int32
    assert len(bl) == 1, '补丁代码里应只有一条 bl'
    off = int.from_bytes(code[bl[0]:bl[0] + 4], 'little') & 0x3ffffff
    assert put_at + bl[0] + ((off - (1 << 26) if off >> 25 else off) << 2) == plt_of(lib, 'property_get_int32'), ver
    func = [(v, s) for n, v, s in dynsyms(lib) if n == NUPLAYER_FUNC]
    assert len(func) == 1 and func[0][0] <= call_at < func[0][0] + func[0][1], ver
    rows = [(put_at + i, bytes(4), code[i:i + 4]) for i in range(0, len(code), 4)]
    # 最后才改调用的地方，没写完也不会用到
    rows.append((call_at, bytes.fromhex(NUPLAYER_OLD), (0x94000000 | (put_at - call_at) // 4).to_bytes(4, 'little')))
    for at, old, new in rows:
        assert lib[at:at + 4] == old, (ver, hex(at))
    return ''.join('%x\t%s\t%s\t%s\n' % (a, o.hex(), n.hex(), ''.join('\\%03o' % b for b in n)) for a, o, n in rows if n != o).encode()

# 安装时就编译成本机代码：系统先编译，再换上新版、通知 App 启动，它一启动用的就是编译好的（Android 16 起的 pm 有这个选项）。
# 只装不编译的话，要等手机闲着、充着电系统才编译，在那之前打开、切页、滑动都会顿。
# 装完再编译也来不及：App 一装好就启动常驻服务，进程不会自己重启，用的一直是编译之前的代码。
INSTALL_COMPILED = [
    ('timeout -s TERM -k 2 50 /system/bin/sh "$M/install-app.sh" run', 'timeout -s TERM -k 2 230 /system/bin/sh "$M/install-app.sh" run'),
    ('''"$BB" timeout -s TERM -k 1 35 pm install -r --user 0 "$T/base.apk" || exit 1
''', '''out=$("$BB" timeout -s TERM -k 1 160 pm install -r --dexopt-compiler-filter speed --user 0 "$T/base.apk" 2>&1); result=$?
echo "$out" | head -n 5
case "$out" in *'nknown option'*)
    echo '系统不能在安装时编译，照原来那样装，装好后再编译。'
    "$BB" timeout -s TERM -k 1 35 pm install -r --user 0 "$T/base.apk"; result=$? ;;
esac
[ "$result" = 0 ] || exit 1
'''),
]
FIX_APP_LEVELS = r'''# 以数据目录本身为准：里面所有文件设成和目录完全相同的标签（同安卓 installd），属主是 root 的改回 App。
# App 以普通 App 身份建过文件（app_data_file + 4 个类别）、之后作为特权 App 运行时（privapp_data_file + 2 个类别）就写不了。
fix_app_levels() {
    local top uid gid f n=0
    top=$(stat -c %C "$1") || return 1
    uid=$(stat -c %u "$1") && gid=$(stat -c %g "$1") || return 1
    [ "$uid" != 0 ] || return 0
    while IFS= read -r f; do
        [ "$(stat -c %C "$f")" = "$top" ] || n=$((n+1))
    done <<EOF_FIND
$(find "$1" -xdev 2>/dev/null)
EOF_FIND
    if [ "$n" != 0 ]; then
        if chcon -R "$top" "$1"; then echo "数据目录有 $n 个文件标签和目录不同，已改成 $top：$1"
        else echo "数据目录有 $n 个文件标签和目录不同，没改成：$1"; fi
    fi
    find "$1" -xdev -user 0 -exec chown "$uid:$gid" {} + 2>/dev/null
    return 0
}
'''

def runpath_at(lib):
    ph = patch_libs.phdrs(lib)
    off = lambda va: next(p['off'] + va - p['va'] for p in ph if p['type'] == 1 and p['va'] <= va < p['va'] + p['fsz'])
    d = next(p for p in ph if p['type'] == 2)
    tags = {}
    for i in range(0, d['fsz'], 16):
        tag, val = struct.unpack_from('<qQ', lib, d['off'] + i)
        tags.setdefault(tag, val)
    return off(tags[5]) + tags[29]  # DT_STRTAB + DT_RUNPATH

def fix_text(name, lib):
    kind, count, want = TEXT_FIX[name]
    old, new = (RUNPATH_OLD + b'\0', RUNPATH_NEW + b'\0' * (len(RUNPATH_OLD) - len(RUNPATH_NEW) + 1)) if kind == 'runpath' else (DAX_OLD, DAX_NEW)
    assert len(old) == len(new) and lib.count(old) == count, (name, lib.count(old))
    if kind == 'runpath':
        assert lib.index(old) == runpath_at(lib), name  # 改的正是运行时找库的目录
    new_lib = lib.replace(old, new)
    assert len(new_lib) == len(lib)
    assert sha(new_lib) == want, name
    return new_lib

def fix_ac4dec(lib):
    assert sha(lib) == AC4DEC_SHA, AC4DEC
    b = bytearray(lib)
    rx = [p for p in patch_libs.phdrs(lib) if p['type'] == 1 and p['flags'] & 1][0]
    off = lambda va: va - rx['va'] + rx['off']
    assert all(rx['va'] <= v < rx['va'] + rx['fsz'] for at, _, to in AC4DEC_FIX for v in (at, to))
    for at, old, to in AC4DEC_FIX:
        o = off(at)
        assert b[o:o + 4] == bytes.fromhex(old), hex(at)
        word = int.from_bytes(b[o:o + 4], 'little')
        assert word >> 26 == 0x25, hex(at)  # 原来是 bl
        assert b[off(to):off(to) + 4] == bytes.fromhex('5f2403d5'), hex(to)  # 目标是函数开头（bti c）
        b[o:o + 4] = (0x94000000 | ((to - at) // 4) & 0x3ffffff).to_bytes(4, 'little')
    hook = open(AC4_HOOK, 'rb').read()
    assert sha(hook) == AC4_HOOK_SHA, '补丁代码和审过的版本不同'
    at, old = AC4_PC_CTX
    assert b[off(at):off(at) + len(old) // 2] == bytes.fromhex(old), '0x2d2514 前面不是调虚表 0x98'
    for at, old, kind, slot in AC4_MC:
        o = off(at)
        assert b[o:o + 4] == bytes.fromhex(old), hex(at)
        word = int.from_bytes(b[o:o + 4], 'little')
        if kind == 'bl':
            assert word >> 26 == 0x25 and at + ((word & 0x3ffffff) << 2) == AC4_QUERY_MEM or at in (0x2d0af8, 0x2d2514, 0x2d0dd8, 0x2cfeec, 0x2d4578), hex(at)
        to = AC4_HOOK_AT + slot
        b[o:o + 4] = ((0x94000000 if kind == 'bl' else 0x14000000) | ((to - at) // 4) & 0x3ffffff).to_bytes(4, 'little')
    for at, old, new in [AC4_ROOM, AC4_KIND_LOG] + AC4_CLIENT_FIX:
        assert b[off(at):off(at) + 4] == bytes.fromhex(old), hex(at)
        b[off(at):off(at) + 4] = bytes.fromhex(new)
    patch_libs.put_code(b, AC4_HOOK_AT, hook)
    return bytes(b)

def fix_ddpdec(lib):
    assert sha(lib) == DDPDEC_SHA, DDPDEC
    hook = open(DDP_HOOK, 'rb').read()
    assert sha(hook) == DDP_HOOK_SHA, '补丁代码和审过的版本不同'
    b = bytearray(lib)
    rx = [p for p in patch_libs.phdrs(lib) if p['type'] == 1 and p['flags'] & 1][0]
    for at, old in DDP_MAX:
        old = bytes.fromhex(old); o = at - rx['va'] + rx['off']
        assert b[o:o + len(old)] == old, hex(at)
        last = at + len(old) - 4
        b[o + len(old) - 4:o + len(old)] = (0x94000000 | (DDP_HOOK_AT - last) // 4).to_bytes(4, 'little')
    patch_libs.put_code(b, DDP_HOOK_AT, hook)
    return bytes(b)

# ---- 索尼 DSEE（python3 build.py --dsee）----
# 索尼的库和参数不在仓库里，要自己从 Xperia 1 VIII 提取后放进 dsee/sony/（见 dsee/README.md）。不加 --dsee 时，产物里没有任何相关文件。
DSEE = os.path.join(HERE, 'dsee')
DSEE_LIB = 'libsonydseeaudioresampler.so'
DSEE_SHA = '030b1991d2031e52c0d87ac97b9fc5dfeb9406c29ff34461485885ee7b39cf3c'     # dsee/build.sh 编译出来的转接库
DSEE_PARAMS = {
    'dsx_param_file.bin': 'dfc87d4b071c8b6a295690daefc2df889e827c393ae0411d54bcd14d5d3956f4',
    'DrangeparaAAC128.bin': '6094fc762f13976c6c1816e4c73dd3a4ef7e6bdec1011971f4a331639f25e48d',
    'DrangeparaAAC256.bin': 'f39d91152c820d666416b2e2b3dd9b4e2eea8bdbec0da9b3a82399e5ae95ad7f',
}
def add_dsee(out, rows):
    sys.path.insert(0, DSEE)
    import patch_dsee
    read = lambda *p: open(os.path.join(DSEE, *p), 'rb').read()
    # 杜比音效的外壳改为先打开转接库，转接库再去打开 libswdap.so（文件名长度相同）
    old, new = b'/vendor/lib64/soundfx/libswdap.so\0', b'/vendor/lib64/soundfx/libsdsee.so\0'
    b = out[patch_libs.AIDL]
    assert b.count(old) == 1 and len(old) == len(new)
    out[patch_libs.AIDL] = b.replace(old, new)
    shim = read('out', 'libsdsee.so')
    assert sha(shim) == DSEE_SHA, '转接库和审过的版本不同，先运行 dsee/build.sh'
    add = [('system/vendor/lib64/soundfx/libsdsee.so', shim, 'vendor_file'),
           ('system/vendor/lib64/soundfx/' + DSEE_LIB, patch_dsee.patch(read('sony', DSEE_LIB)), 'vendor_file')]
    for f, h in DSEE_PARAMS.items():
        b = read('sony', f); assert sha(b) == h, f
        add.append(('system/odm/etc/dolby/' + f, b, 'vendor_configs_file'))
    for s, b, label in add:
        assert s not in out, s
        out[s] = b
        rows.append((s, '/' + s[len('system/'):], len(b), '0644', f'u:object_r:{label}:s0'))
    # 版本号加后缀；不带更新地址，免得 KernelSU 把它更新成没有 DSEE 的公开版
    p = re.sub(r'(?m)^version=(.*)$', r'version=\1-dsee1', out['module.prop'].decode())
    out['module.prop'] = re.sub(r'(?m)^updateJson=.*\n?', '', p).encode()

def patched(name, lib):
    if name == AC4DEC:
        new = fix_ac4dec(lib)
    elif name == DDPDEC:
        new = fix_ddpdec(lib)
    elif name == patch_libs.AIDL:
        assert sha(lib) == patch_libs.AIDL_SHA, name
        hook = open(HOOK, 'rb').read()
        assert sha(hook) == patch_libs.HOOK_SHA, '补丁代码和审过的版本不同'
        new = patch_libs.patch_aidl(lib, hook)[0]
    elif name == patch_libs.SWDAP:
        assert sha(lib) == patch_libs.SWDAP_SHA, name
        new = patch_libs.patch_swdap(lib, open(HOOK_SWDAP, 'rb').read())
    else:
        assert sha(lib) == patch_libs.DMSHAL_SHA, name
        hook = open(HOOK_DMS, 'rb').read()
        assert sha(hook) == patch_libs.HOOK_DMS_SHA, '补丁代码和审过的版本不同'
        new = patch_libs.patch_dmshal(lib, hook)[0]
    assert sha(new) == PATCHED[name] and len(new) == len(lib), (name, sha(new))
    return new

def main():
    raw = open(SRC, 'rb').read()
    assert sha(raw) == SRC_SHA, '原压缩包已变化'
    z = zipfile.ZipFile(SRC)
    out = {}
    for root, _, files in os.walk(MOD):
        for f in files:
            p = os.path.join(root, f)
            b = open(p, 'rb').read()
            assert b'\r' not in b or p.endswith(('.hrir', '.dex')), 'CRLF: ' + p   # .hrir、.dex 是二进制数据
            out[os.path.relpath(p, MOD).replace(os.sep, '/')] = b
    for f in ('install-app.sh', 'sepolicy.rule'):
        out[f] = z.read(f)
    want = dict(reversed(l.split()) for l in open(os.path.join(APP, 'sha256.txt')))
    app = {f: open(os.path.join(APP, f), 'rb').read() for f in ('LunarisDolby.apk',) + HELPER}
    assert all(sha(b) == want[f] for f, b in app.items()), 'app/out 和 build_app.py 生成的不同'
    for f in HELPER: out[f] = app[f]
    old, new = b'/system/system_ext/priv-app/LunarisDolby/LunarisDolby.apk', b'/system/system_ext/priv-app/LunarisDolby.apk'
    assert out['install-app.sh'].count(old) == 1
    out['install-app.sh'] = out['install-app.sh'].replace(old, new)
    # 系统更新（17.0.2）后 restorecon -RF 给数据目录里的文件重打标签时丢了 App 自己的类别（:c512,c768 这种），
    # App 写不了自己的文件（files/autoeq/index.json EACCES）就闪退。restorecon 之后以目录本身的标签和属主为准改回来。
    old = b'        restorecon -RF "$path" || { echo "\xe6\x95\xb0\xe6\x8d\xae\xe6\xa0\x87\xe7\xad\xbe\xe4\xbf\xae\xe5\xa4\x8d\xe5\xa4\xb1\xe8\xb4\xa5\xef\xbc\x9a$path"; return 1; }\n'
    assert out['install-app.sh'].count(old) == 1
    out['install-app.sh'] = out['install-app.sh'].replace(old, old + b'        fix_app_levels "$path" || return 1\n')
    old = b'repair_app_data_labels() {\n'
    assert out['install-app.sh'].count(old) == 1
    out['install-app.sh'] = out['install-app.sh'].replace(old, FIX_APP_LEVELS.encode() + old)
    for old, new in INSTALL_COMPILED:
        assert out['install-app.sh'].count(old.encode()) == 1, old
        out['install-app.sh'] = out['install-app.sh'].replace(old.encode(), new.encode())
    labels = {}
    for l in z.read('labels.tsv').decode().splitlines():
        s, mode, label = l.split('\t'); labels[s] = (mode, label)
    rows = []
    done = set()
    for l in z.read('mounts.tsv').decode().splitlines():
        s, target, h = l.split('\t')
        b = z.read(s)
        assert sha(b) == h, s
        if s.startswith(DROP): continue
        if s == ODM_FX:
            raw_fx = open(os.path.join(HERE, 'stock', 'audio_effects_config.xml'), 'rb').read()
            assert sha(raw_fx) == STOCK['/odm/etc/audio_effects_config.xml'], '手机原音效配置不对'
            b = dolbyize(raw_fx.decode()).encode()
        if s == PRIVAPP_XML:
            # 玻璃版 App 有“空间音频”开关，要用系统的 setSpatializerEnabled（特权权限），清单和白名单必须一致
            b = PRIVAPP_XML_BODY
        if s in PATCHED: b = patched(s, b); done.add(s)
        if s in patch_libs.SERVICE_FIX: b = patch_libs.patch_service(s, b)
        if s in TEXT_FIX: b = fix_text(s, b); done.add(s)
        mode, label = labels[s]
        if s.startswith(LIBDIR_OLD):
            assert target == '/' + s[len('system/'):] and '/' not in s[len(LIBDIR_OLD):]
            s = LIBDIR_NEW + s[len(LIBDIR_OLD):]; target = '/' + s[len('system/'):]
            assert s not in out, s
        if s == CODECS:
            s, target, b = CODECS_NEW, '/' + CODECS_NEW[len('system/'):], merge_codecs(b.decode()).encode(); done.add(CODECS)
        if s == APK_OLD:
            s, target, b = APK_NEW, '/' + APK_NEW[len('system/'):], app['LunarisDolby.apk']; done.add(APK_OLD)
        out[s] = b
        rows.append((s, target, len(b), mode, label))
    sku_raw = open(SKU_STOCK, 'rb').read()
    out[SKU_FX] = dolbyize(sku_raw.decode()).encode()
    rows.append((SKU_FX, '/' + SKU_FX[len('system/'):], len(out[SKU_FX]), '0644', 'u:object_r:vendor_configs_file:s0'))
    spat_raw = open(SPAT_STOCK_FILE, 'rb').read()
    assert SPAT_LIB not in out
    out[SPAT_LIB] = stereo_spat(spat_raw)
    # 标签在安装时照手机上的原文件填（customize.sh 替换 @SPATLABEL@）
    rows.append((SPAT_LIB, '/' + SPAT_LIB[len('system/'):], len(out[SPAT_LIB]), '0644', '@SPATLABEL@'))
    assert done == set(PATCHED) | set(TEXT_FIX) | {APK_OLD, CODECS}, done
    for f, (h, s, label) in GAMEDAP_IN.items():   # 游戏杜比
        b = open(os.path.join(GAMEDAP, f), 'rb').read()
        assert sha(b) == h, f
        assert s not in out, s
        out[s] = b
        if label: rows.append((s, '/' + s[len('system/'):], len(b), '0644', label))
    b = gamedap_aidl(z.read(patch_libs.AIDL))
    assert GDP_AIDL not in out
    out[GDP_AIDL] = b
    rows.append((GDP_AIDL, '/' + GDP_AIDL[len('system/'):], len(b), '0644', 'u:object_r:vendor_file:s0'))
    if '--dsee' in sys.argv[1:]: add_dsee(out, rows)
    assert sha(z.read(VENDOR_DAX)) == sha(out[ODM_DAX]), '两份杜比配置不同，不能只留 odm 那份'
    assert not any(t.startswith(('/system_ext/lib64/dolbyaidl', '/vendor/etc/dolby', '/system_ext/priv-app/LunarisDolby/')) for _, t, *_ in rows)
    assert 'skip_mount' not in out   # 要不要由 customize.sh 按元模块决定：meta-overlayfs 安装时见到它就不复制文件
    out['files.tsv'] = ''.join(f'{s}\t{t}\t{n}\t{l}\n' for s, t, n, m, l in rows).encode()
    out['labels.tsv'] = ''.join(f'{s}\t{m}\t{l}\n' for s, t, n, m, l in rows).encode()
    v = ''
    for name, src, target, label in VINTF:
        b = z.read(src); out['early/' + name] = b
        v += f'{name}\t{target}\t{STOCK[target]}\t{sha(b)}\t{label}\n'
    out['early/vintf.tsv'] = v.encode()
    # 手机上的 clearkey 清单和记录的版本不同时，安装脚本把这三条杜比服务加到本机那份的末尾（见 customize.sh）
    ck = out['early/vintf/clearkey.xml'].decode()
    blocks = re.findall(r'    <hal format="[a-z]+">\n.*?</hal>\n', ck, re.S)
    assert len(blocks) == 4 and 'IDrmFactory/clearkey' in blocks[0] and all('clearkey' not in b for b in blocks[1:])
    out['early/vintf/clearkey.add'] = ''.join(blocks[1:]).encode()
    out['stock.conf'] = f"EFFECTS_STOCK={STOCK['/odm/etc/audio_effects_config.xml']}\nEFFECTS_OURS={sha(out['system/odm/etc/audio_effects_config.xml'])}\n".encode()
    out['stock.conf'] += f'SKU_STOCK={sha(sku_raw)}\nSKU_OURS={sha(out[SKU_FX])}\n'.encode()
    # 覆盖安装时手机读到的是旧版模块挂上的那份：1.5.0 起加了游戏杜比音效，旧版（1.3.1～1.4.0）的也要认
    out['stock.conf'] += f'EFFECTS_PREV={EFFECTS_PREV}\nSKU_PREV={SKU_PREV}\n'.encode()
    out['stock.conf'] += f'SPAT_STOCK={SPAT_STOCK_SHA}\nSPAT_OURS={SPAT_OURS_SHA}\n'.encode()
    out['stock.conf'] += f'PLAYER_STOCK={PLAYER_SHA}\n'.encode()
    # 认得的系统播放器版本：校验值:代码段位置:系统版本（指令表 nuplayer-<系统版本>.tsv）
    out['stock.conf'] += ('NUPLAYER_STOCK="%s"\n' % ' '.join(f'{h}:{t:08x}:{v}' for v, _, h, t, _, _ in NUPLAYER)).encode()
    # PMA110/PMA120 的这两个系统播放器库和 PJZ110 逐字节相同（已核对哈希），补丁原样适用
    out['player.tsv'] = player_rows()
    for v, *rest in NUPLAYER:
        out[f'nuplayer-{v}.tsv'] = nuplayer_rows(v, *rest)
    prop = dict(l.split('=', 1) for l in out['module.prop'].decode().splitlines())
    os.makedirs(DIST, exist_ok=True)
    dst = os.path.join(DIST, f"dolby_x9ultra-{prop['version']}.zip")
    with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED, compresslevel=9) as w:
        for name in sorted(out):
            i = zipfile.ZipInfo(name, (2026, 12, 2, 0, 0, 0))
            i.create_system = 3
            i.external_attr = (0o100755 if name.endswith('.sh') or '/bin/hw/' in name or name in ('audioinfo', 'atmosprobe') else 0o100644) << 16
            i.compress_type = zipfile.ZIP_DEFLATED
            w.writestr(i, out[name])
    print(dst); print('文件', len(rows), '条，压缩包', os.path.getsize(dst), '字节，sha256', sha(open(dst, 'rb').read()))
main()
