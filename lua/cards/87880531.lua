-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87880531, "Diffusion Wave-Motion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "(This card is not treated as a \"Fusion\" card.)\nIf your opponent controls a monster: Pay 1000 LP, then target 1 Level 7 or higher Spellcaster monster you control; this turn, it must attack all monsters your opponent controls once each, also other monsters you control cannot attack. The effects of mon",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Spellcaster", kind = "monster", levelMin = 7 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
