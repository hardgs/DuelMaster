-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1474910, "Bee List Soldier", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card and 1 face-up Insect monster, except \"Bee List Soldier\"; draw 2 cards.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
