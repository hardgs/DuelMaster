-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64964750, "Sales Ban", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Declare 1 card name; for the rest of this turn, your opponent cannot activate cards, or the effects of cards, with the same original name as that declared card. The same restrictions apply to you, but for the rest of this Duel instead of just this turn. You can only activate 1 \"Sales Ban\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
