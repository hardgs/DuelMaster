-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9794980, "Knightmare Incarnation Idlee", function(c)
  c:continuous{
    range = { "monster" },
    description = "Level 9 monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", level = 9 }, t, g) end,
  }
end)
