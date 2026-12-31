-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72345736, "Six Samurai United", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Six Samurai\" monster(s) is Normal or Special Summoned, place 1 Bushido Counter on this card (max. 2).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Bushido", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card to the GY; draw 1 card for each Bushido Counter on this card.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
