-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59957503, "Cash Back", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card, or monster effect, by paying their Life Points: Negate the activation, and if you do, return it to the Deck.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
