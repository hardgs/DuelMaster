-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99064191, "Xyz Wrath", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Level 5 or higher monster's effect is activated (except during the Damage Step), and you control an Xyz Monster: You can discard 1 card; negate the effect, and if you do, destroy that monster.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
