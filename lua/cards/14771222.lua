-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14771222, "Shore Knight", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if the battle position of this face-up card on the field is changed: Send 1 WATER monster from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
