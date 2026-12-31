-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77527210, "Soul of Purity and Light", function(c)
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 300 ATK during their Battle Phase only.",
    stat = { atk = -300 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
