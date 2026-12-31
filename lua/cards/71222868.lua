-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71222868, "Raidraptor - Rising Rebellion Falcon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "If this card is Xyz Summoned: You can destroy as many cards your opponent controls as possible, then if this card has 3 or more \"Raidraptor\" Xyz Monsters with different names as material, inflict damage to your opponent equal to the combined original ATK of the destroyed monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 3 materials from this card, then target 1 \"Raidraptor\" Xyz Monster in your GY; this card gains that monster's effects until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 3 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "raidraptor" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
