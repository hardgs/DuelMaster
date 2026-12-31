-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17601919, "Pumprincess the Princess of Ghosts", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 100 ATK and DEF for each Pumpkin Counter on this card.",
    stat = { atk = -100, def = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
