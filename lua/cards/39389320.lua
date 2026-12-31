-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39389320, "Battleguard King", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute any number of Warrior-Type monsters, except this card; for each Tributed monster, this card gains 1 additional attack during each Battle Phase this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
