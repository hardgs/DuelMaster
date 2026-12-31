-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59718521, "Mind Over Matter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a monster would be Normal or Special Summoned, OR a Spell/Trap Card is activated: Tribute 1 Psychic-Type monster; negate the Summon or activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Psychic", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
