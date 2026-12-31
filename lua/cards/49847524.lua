-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49847524, "Flame Administrator", function(c)
  c:continuous{
    range = { "monster" },
    description = "All Link Monsters you control gain 800 ATK.",
    stat = { atk = 800 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isLink = true }, t, g) end,
  }
end)
