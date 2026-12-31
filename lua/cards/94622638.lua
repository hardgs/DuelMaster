-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94622638, "Genex Ally Powercell", function(c)
  c:continuous{
    range = { "monster" },
    description = "Other face-up monsters you control with the same Attribute as this card gain 500 ATK.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", faceUp = true }, t, g) end,
  }
end)
