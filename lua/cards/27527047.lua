-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27527047, "Secret Guards of the Ice Barrier", function(c)
  c:continuous{
    range = { "monster" },
    description = "Face-up \"Ice Barrier\" monsters you control cannot be targeted by effects of your opponent's Effect Monsters.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "ice barrier" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
