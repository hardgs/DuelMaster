-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34031284, "Ojama Emperor", function(c)
  c:continuous{
    range = { "monster" },
    description = "While \"Ojama Country\" is in a Field Zone, this card gains 3000 ATK, also it cannot be destroyed by card effects.",
    stat = { atk = 3000 },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 non-Link \"Ojama\" monster in your GY; Special Summon it, also for the rest of this turn, you cannot Special Summon monsters from the Extra Deck, except Fusion Monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "ojama" }, kind = "monster", notLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
