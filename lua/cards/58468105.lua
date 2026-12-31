-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58468105, "Dangerous Frightfur Nightmary", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets this card on the field (Quick Effect): You can banish 1 \"Frightfur\" monster from your Extra Deck; negate that effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
