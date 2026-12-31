-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62437430, "Different Dimension Deepsea Trench", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card resolves: Banish 1 WATER monster from your hand, Graveyard, or face-up on your field. Then, when this face-up card on the field is destroyed: Special Summon that banished monster to your side of the field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
