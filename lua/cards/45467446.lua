-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45467446, "Dragon Spirit of White", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can target 1 Spell/Trap your opponent controls; banish it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "If your opponent controls a monster (Quick Effect): You can Tribute this card; Special Summon 1 \"Blue-Eyes White Dragon\" from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "blue-eyes white dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
