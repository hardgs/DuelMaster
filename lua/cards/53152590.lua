-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53152590, "Iron Chain Coil", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, you can select 1 \"Iron Chain\" monster you control to have it gain 300 ATK and DEF as long as this card is face-up on the field.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "iron chain" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
