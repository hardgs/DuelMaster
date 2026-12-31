-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84404797, "Redeemable Jar", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 Trap from your GY; add from your GY to your hand, 1 Trap with a different original name from that banished card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { kind = "trap" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
