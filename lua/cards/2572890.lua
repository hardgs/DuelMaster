-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2572890, "Majespecter Tempest", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster(s) would be Special Summoned, or a monster effect is activated: Tribute 1 WIND Spellcaster-Type monster; negate the Summon or activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Spellcaster", attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
