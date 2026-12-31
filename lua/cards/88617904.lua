-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88617904, "Promotion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Level 3 or lower EARTH Warrior monster you control; send it to the GY, and if you do, Special Summon 1 Level 4 or higher EARTH Warrior monster from your Deck, then, if you control a \"Puppet\" monster that was originally an EARTH Warrior, that Special Summoned monster gains ATK/DEF equal to t",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Warrior", attribute = "EARTH", kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "EARTH", kind = "monster", levelMin = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
