-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77538567, "Dark Bribe", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card: Your opponent draws 1 card, also negate the Spell/Trap activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
