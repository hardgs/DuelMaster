-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98319530, "\"Infernoble Arms - Almace\"", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "While this card is equipped to a monster: You can equip 1 \"Infernoble Arms\" Equip Spell from your Deck or GY, except \"\"Infernoble Arms - Almace\"\", to 1 appropriate monster you control, then destroy this card.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent to the GY because the equipped monster is sent to the GY: You can target 1 of your FIRE Warrior monsters that is banished or in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { race = "Warrior", attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
