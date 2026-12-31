-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76045757, "Dark Sacrifice", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a card or effect that would destroy a card(s) on the field: Negate the effect, then send 1 Level 3 or lower DARK monster from your Deck to your GY.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
