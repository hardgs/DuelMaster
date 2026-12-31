-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83705073, "Valkyrie Erda", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control this card, Special Summoned by the effect of a \"Valkyrie\" card, all face-up monsters your opponent controls lose 1000 ATK.",
    stat = { atk = -1000 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "valkyrie" }, kind = "monster", faceUp = true }, t, g) end,
  }
end)
