-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80163754, "Burst Breath", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 Dragon-Type monster; destroy all face-up monsters on the field whose DEF is less than or equal to the ATK the Tributed monster had on the field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
