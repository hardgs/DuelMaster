-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3594985, "Majespecter Draco - Ryu", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a \"Majespecter\" or \"Dracoslayer\" card in your other Pendulum Zone: You can add 1 \"Majespecter\" card from your Deck to your hand, then you can destroy 1 card in your Pendulum Zone.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "majespecter" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "2 Level 4 monsters\nIf you can Pendulum Summon Level 4, you can Pendulum Summon this face-up card from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "pendulumSummon" })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Tributed while this card is on the field (except during the Damage Step): You can detach 1 material from this card; Special Summon 1 Level 6 or lower WIND Spellcaster monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", attribute = "WIND", kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
