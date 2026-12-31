-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22842214, "Sea Lancer", function(c)
  c:ignition{
    range = { "banished" },
    description = "You can target any number of your banished Fish, Sea Serpent, and Aqua-Type monsters; equip them to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "banished", who = "me", filter = { race = "Sea Serpent", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this face-up card on the field would be destroyed, you can destroy 1 of those cards, instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK while equipped with a monster(s) by this effect.",
    stat = { atk = 1000 },
  }
end)
