-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76213610, "Officiator of Doom Samuel", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can detach 1 material from this card, then target 1 Zombie monster in your GY; Special Summon it, then you can negate the effects of 1 monster your opponent controls with ATK less than or equal to that monster.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Zombie", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can target 1 monster in either GY; shuffle it into the Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
