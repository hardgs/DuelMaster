-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65824822, "Dark Deal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent activates a Normal Spell Card: Pay 1000 Life Points; the effect of that Normal Spell Card becomes \"Your opponent discards 1 random card\".",
    cost = function(g)
      if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
