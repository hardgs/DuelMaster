-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10529441, "Foolish Trap Hole", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When a monster effect is activated on your opponent's field, during a turn your opponent has Special Summoned: Destroy the monster that activated its effect, then if your opponent controls a card(s) in its adjacent Monster Zones and/or Spell & Trap Zones, destroy them.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
