-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95245571, "Scareclaw Twinsaw", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Scareclaw\" monster, then target 2 cards your opponent controls; destroy them, and if you do, if you control \"Visas Starfrost\", banish those destroyed cards instead of sending them to the GY. If a Link-3 or higher monster is on the field: You can banish this card from your GY; for the rest",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "scareclaw" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
