-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73040500, "Fabled Urustos", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you have 2 or less cards in your hand, all face-up \"Fabled\" monsters you control gain 400 ATK.",
    stat = { atk = 400 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "fabled" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
