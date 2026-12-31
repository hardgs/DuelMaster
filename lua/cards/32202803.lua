-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32202803, "Bujingi Wolf", function(c)
  c:continuous{
    range = { "monster" },
    description = "Other Beast, Beast-Warrior, and Winged Beast-Type monsters you control cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Winged Beast", kind = "monster" }, t, g) end,
  }
end)
