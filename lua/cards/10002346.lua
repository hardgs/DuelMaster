-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10002346, "Gachi Gachi Gantetsu", function(c)
  c:continuous{
    range = { "monster" },
    description = "Face-up monsters you control gain 200 ATK and DEF for each Xyz Material attached to this card.",
    stat = { atk = 200, def = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isXyz = true, faceUp = true }, t, g) end,
  }
end)
