-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12682213, "Iron Thunder", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated on the field: Pay half your LP; negate the activation, and if you do, destroy that card, then destroy any other cards in the same column the destroyed card was in, that are in the Monster Zones or Spell & Trap Zones.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
