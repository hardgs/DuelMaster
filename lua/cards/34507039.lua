-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34507039, "Wiretap", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Trap Card is activated: Negate the activation, and if you do, shuffle that card into the Deck.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
