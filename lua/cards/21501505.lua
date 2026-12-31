-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21501505, "Cairngorgon, Antiluminescent Knight", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when another card or effect is activated that targets exactly 1 card on the field (and no other cards): You can detach 1 Xyz Material from this card, then target another card on the field that would be an appropriate target for that card/effect; that card/effect now targets the new target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
