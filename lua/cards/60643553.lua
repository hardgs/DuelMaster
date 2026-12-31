-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60643553, "Ghost Sister & Spooky Dogwood", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During either turn, except the End Phase (Quick Effect): You can discard this card; apply this effect this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
