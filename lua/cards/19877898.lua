-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19877898, "Ultimate Insect LV7", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of \"Ultimate Insect LV5\", while it remains on the field all your opponent's monsters lose 700 ATK and DEF.",
    stat = { atk = -700, def = -700 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "ultimate insect lv5" }, race = "Insect", kind = "monster" }, t, g) end,
  }
end)
