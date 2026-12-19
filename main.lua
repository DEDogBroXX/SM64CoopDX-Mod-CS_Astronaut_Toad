-- name: [CS] \\#0056ff\\Astronaut Toad
-- description: [CS] Astronaut Toad Made By \\#0056bb\\\D\\#0056ff\\o\\#0080ff\\g\\#00aaff\\B\\#00d4ff\\r\\#00b7ff\\o\

local TEXT_MOD_NAME = "Astronaut Toad"

if not _G.charSelectExists then
    djui_popup_create("\\#ffffdc\\\n"..TEXT_MOD_NAME.."\nRequires the Character Select Mod\nto use as a Library!\n\nPlease enable Character Select\nand restart the game!", 6)
    return 0
end

local E_MODEL_ASTRONAUT_TOAD = smlua_model_util_get_id("astronaut_toad_geo")
local TEX_ASTRONAUT_TOAD_ICON = get_texture_info("astronaut_toad-icon")

local CT_ASTRONAUT_TOAD = _G.charSelect.character_add(
    "Astronaut Toad",
    {"Blue-spotted space explorer.", "To the moon, and beyond!"},
    "Original model: Nintendo/Toad",
    {r = 70, g = 110, b = 230},
    E_MODEL_ASTRONAUT_TOAD,
    CT_TOAD,
    TEX_ASTRONAUT_TOAD_ICON,
    1.0
)

_G.charSelect.character_set_nickname(CT_ASTRONAUT_TOAD, "Astronaut Toad")

if _G.charSelect.character_add_animations and CHAR_ANIM_IDLE_HEAD_LEFT then
    local IDLE_ANIM_FIX = "toad_anim_cs_menu"
    _G.charSelect.character_add_animations(E_MODEL_ASTRONAUT_TOAD, {
        [CHAR_ANIM_IDLE_HEAD_LEFT]   = IDLE_ANIM_FIX,
        [CHAR_ANIM_IDLE_HEAD_RIGHT]  = IDLE_ANIM_FIX,
        [CHAR_ANIM_IDLE_HEAD_CENTER] = IDLE_ANIM_FIX,
    })
end

print("[Astronaut Toad] Character registered! ID=" .. tostring(CT_ASTRONAUT_TOAD))
