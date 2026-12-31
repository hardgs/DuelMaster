-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69073023, "Infinitrack Fortress Megaclops", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other monsters' effects, except those of Xyz Monsters.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, except with an Xyz Monster.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Xyz Monster in your GY and 1 card your opponent controls; Special Summon that monster from your GY, and if you do, attach that opponent's card to it as material, also for the rest of this turn, any damage your opponent takes is halved.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
