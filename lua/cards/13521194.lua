-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13521194, "Stygian Street Patrol", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster by battle and sends it to the GY: Inflict damage to your opponent equal to the original Level of that monster in the GY x 100.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 100 })
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish this card from your GY; Special Summon 1 Fiend monster with 2000 or less ATK from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Fiend", kind = "monster", atkMax = 2000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
