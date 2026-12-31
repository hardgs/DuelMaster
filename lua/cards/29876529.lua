-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29876529, "Darklight", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 DARK monster with 1500 or more ATK; destroy all monsters that were Special Summoned this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "DARK", kind = "monster", atkMin = 1500 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
