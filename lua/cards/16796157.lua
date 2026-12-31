-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16796157, "Beast-Warrior Puma", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; add 1 \"D.D.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
