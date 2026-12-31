-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13220032, "Vylon Charger", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up LIGHT monsters you control gain 300 ATK for each Equip Card equipped to this card.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "LIGHT", kind = "monster", faceUp = true }, t, g) end,
  }
end)
