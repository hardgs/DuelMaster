-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34710660, "Electromagnetic Turtle", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Battle Phase (Quick Effect): You can banish this card from your GY; end the Battle Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
