-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32233746, "Vanquishing Light", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster(s) would be Summoned: Tribute 1 \"Lightsworn\" monster; negate the Summon, and if you do, destroy that monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "lightsworn" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
