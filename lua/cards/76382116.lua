-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76382116, "Dovelgus, Generaider Boss of Iron", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute any number of \"Generaider\" monsters and/or Machine monsters; Special Summon, from your hand, in Defense Position, exactly that many \"Generaider\" monsters and/or Machine monsters, all with different names from each other and from the Tributed monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "generaider" }, race = "Machine", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
