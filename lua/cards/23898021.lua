-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23898021, "Lilith, Lady of Lament", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal Summoned, its original ATK becomes 1000.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1000 })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 DARK monster; reveal 3 Normal Traps from your Deck, your opponent randomly chooses 1 for you to Set on your field, and you shuffle the rest back into your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
