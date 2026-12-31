-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40998517, "Frodi, Generaider Boss of Swords", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute any number of \"Generaider\" monsters and/or Warrior monsters, then target that many monsters on the field; destroy them, then your opponent can draw cards equal to the number of monsters destroyed on their field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "generaider" }, race = "Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
