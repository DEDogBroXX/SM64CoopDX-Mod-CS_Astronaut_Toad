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

if _G.charSelect.character_add_caps then
    _G.charSelect.character_add_caps(E_MODEL_ASTRONAUT_TOAD, {
        
        normal    = E_MODEL_ASTRONAUT_TOAD,
        wing      = E_MODEL_ASTRONAUT_TOAD,
        metal     = E_MODEL_ASTRONAUT_TOAD,
        metalWing = E_MODEL_ASTRONAUT_TOAD,
    })
end

local EYE = {
    OPEN = 1, BLINK = 0, HALF = 2,
    CLOSED = 3, LEFT = 4, RIGHT = 5,
    UP = 6, DOWN = 7, DEAD = 8,
}
local eyeTable = {}
local function setEye(anim, eye)
    if anim ~= nil and eye ~= nil then
        eyeTable[anim] = eye
    end
end
setEye(CHAR_ANIM_IDLE_HEAD_LEFT,        EYE.LEFT)
setEye(CHAR_ANIM_IDLE_HEAD_RIGHT,       EYE.RIGHT)
setEye(CHAR_ANIM_IDLE_HEAD_CENTER,      EYE.OPEN)
setEye(CHAR_ANIM_WALKING,               EYE.OPEN)
setEye(CHAR_ANIM_RUNNING,               EYE.OPEN)
setEye(CHAR_ANIM_WING_CAP_FLY,          EYE.UP)
setEye(CHAR_ANIM_JUMP,                  EYE.UP)
setEye(CHAR_ANIM_GROUND_POUND,          EYE.DOWN)
setEye(CHAR_ANIM_GROUND_POUND_LANDING,  EYE.DOWN)
setEye(CHAR_ANIM_SLEEP_IDLE,            EYE.CLOSED)
setEye(CHAR_ANIM_SLEEP_LYING,           EYE.CLOSED)
setEye(CHAR_ANIM_FALL_OVER_BACKWARDS,   EYE.DEAD)
setEye(CHAR_ANIM_MISSING_CAP,           EYE.UP)

local animFix = {}
local function setAnim(anim, name)
    if anim ~= nil then
        animFix[anim] = name
    end
end
setAnim(CHAR_ANIM_IDLE_HEAD_LEFT,   "toad_anim_cs_menu")
setAnim(CHAR_ANIM_IDLE_HEAD_RIGHT,  "toad_anim_cs_menu")
setAnim(CHAR_ANIM_IDLE_HEAD_CENTER, "toad_anim_cs_menu")
if _G.charSelect.character_add_animations then
    _G.charSelect.character_add_animations(E_MODEL_ASTRONAUT_TOAD, animFix, eyeTable)
end

print("[Astronaut Toad] Character registered! ID=" .. tostring(CT_ASTRONAUT_TOAD))
