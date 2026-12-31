-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72881007, "Crystal Abundance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 4 \"Crystal Beast\" cards from your Spell & Trap Card Zone to the Graveyard; send all cards on the field to the Graveyard, then Special Summon as many \"Crystal Beast\" monsters as possible from your Graveyard, up to the number of cards your opponent controlled that were sent to the Graveyard by th",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
