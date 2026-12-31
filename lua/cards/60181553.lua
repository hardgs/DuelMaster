-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60181553, "Mira the Star-Bearer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Level 4 or lower monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", levelMax = 4 }, t, g) end,
  }
end)
