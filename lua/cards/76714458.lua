-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76714458, "Spell of Pain", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When your opponent activates a card or effect that would inflict effect damage to you: Your opponent takes the effect damage from that card or effect, instead.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
