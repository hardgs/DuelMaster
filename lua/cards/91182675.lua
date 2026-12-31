-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91182675, "Mythical Beast Jackal", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no card in your other Pendulum Zone: You can target 1 face-up card you control that you can place a Spell Counter on; destroy this card, and if you do, place 1 Spell Counter on that card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { kind = "spell", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can remove 3 Spell Counters from your field and Tribute this card; Special Summon 1 \"Mythical Beast\" Effect Monster from your Deck, except \"Mythical Beast Jackal\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mythical beast" }, race = "Beast", kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
