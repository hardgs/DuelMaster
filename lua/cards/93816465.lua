-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93816465, "Zero Gardna", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you do, monsters you control cannot be destroyed by battle, and you take no Battle Damage, during this turn.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
