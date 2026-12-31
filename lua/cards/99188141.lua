-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99188141, "The Huge Revolution is Over", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated that would destroy 2 or more cards on the field: Negate the activation, and if you do, banish it.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
