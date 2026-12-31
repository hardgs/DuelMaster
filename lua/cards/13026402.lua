-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13026402, "A-Team: Trap Disposal Unit", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a Trap Card, Tribute this face-up card to negate the activation of the Trap Card and destroy it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isTrap() end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
