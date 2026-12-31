-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92559258, "Servant of Endymion", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "You can remove 3 Spell Counters from this card; Special Summon both this card from your Pendulum Zone and 1 monster from your Deck with 1000 or more ATK that you can place a Spell Counter on, and if you do, place 1 Spell Counter on each.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", atkMin = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per opponent's turn (Quick Effect): You can discard 1 card; place 1 Spell Counter on each card you control that you can place a Spell Counter on.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "cards", who = "me", where = "spelltrap", filter = { kind = "spell" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
