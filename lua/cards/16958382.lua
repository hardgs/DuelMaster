-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16958382, "Malefic Paradigm Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If \"Malefic World\" is not on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Malefic\" card from your Deck to the GY; return 1 of your banished Level 8 Synchro Monsters to the Extra Deck, then you can Special Summon that monster from the Extra Deck, also you can only attack with \"Malefic\" monsters for the rest of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "malefic" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "banished", filter = { kind = "monster", level = 8, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
