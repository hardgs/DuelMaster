-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84664085, "Satellite Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Synchro Summoned: You can target cards your opponent controls, up to the number of Synchro Monsters in your GY; destroy them, and if you do, this card gains 1000 ATK for each card destroyed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Synchro Summoned card is destroyed: You can Special Summon up to 3 Level 8 or lower \"Warrior\", \"Synchron\", and/or \"Stardust\" Synchro Monsters with different names from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "warrior", "synchron", "stardust" }, race = "Warrior", kind = "monster", levelMax = 8, isSynchro = true }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
