-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88923963, "Noble Knight Iyvanne", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Noble Arms\" Equip Spell becomes equipped to this card: You can Special Summon 1 \"Noble Knight Token\" (Warrior/LIGHT/Level 4/ATK 1000/DEF 1000), also you cannot Special Summon monsters for the rest of this turn, except \"Noble Knight\" monsters.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Noble Knight", atk = 0, def = 0, level = 4, attribute = "LIGHT" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While this card is equipped with a \"Noble Arms\" Equip Spell, all other \"Noble Knight\" monsters you control gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "noble arms", "noble knight" }, kind = "spell" }, t, g) end,
  }
end)
