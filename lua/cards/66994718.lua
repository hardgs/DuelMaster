-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66994718, "Raptor's Gust", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card is activated while you control a \"Raidraptor\" card: Negate the activation, and if you do, destroy that card.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
