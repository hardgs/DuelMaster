-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86821010, "Power Break", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only while you control a face-up \"Power Tool Dragon\". Select up to 3 Equip Cards on your side of the field and/or in your Graveyard and return them to the Deck, and inflict 500 damage to your opponent for each card returned.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
