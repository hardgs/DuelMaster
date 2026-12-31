-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50855622, "Ultra Beetrooper Absolute Hercules", function(c)
  c:continuous{
    range = { "monster" },
    description = "After this card is Fusion Summoned, it is unaffected by other cards' effects until the end of your next turn.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the end of the Battle Phase: You can target 1 Insect monster with 3000 or less ATK in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Insect", kind = "monster", atkMax = 3000 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
