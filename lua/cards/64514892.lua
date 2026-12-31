-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64514892, "Fire Fighting Daruma Doll", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Beast, Beast-Warrior, and Winged Beast monster on the field.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { race = "Winged Beast", kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Spell/Trap on each field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    description = "When this card destroys an opponent's monster by battle: You can target 1 of your Beast, Beast-Warrior, or Winged Beast monsters, that is banished or is in your GY; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { race = "Winged Beast", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
