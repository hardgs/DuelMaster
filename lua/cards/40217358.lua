-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40217358, "Blue Duston", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card on the field is destroyed: Banish 1 random card from its controller's hand, face-down, until the Standby Phase of the next turn.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
