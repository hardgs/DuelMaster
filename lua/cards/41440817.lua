-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41440817, "Jelly Cannon", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When a monster declares an attack: Target 1 monster on the field; shuffle it into the Deck.",
    condition = function(g) return (g.attack ~= nil) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
