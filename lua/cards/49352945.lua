-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49352945, "Elemental HERO Storm Neos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You do not use \"Polymerization\".) Once per turn: You can destroy all Spell and Trap Cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is shuffled into the Extra Deck this way: Shuffle all cards on the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
