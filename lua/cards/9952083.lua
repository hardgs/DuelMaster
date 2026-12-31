-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9952083, "Chain Summoning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate as Chain Link 3 or higher: You can conduct up to 3 Normal Summons/Sets this turn, not just 1. You cannot activate this card if multiple cards with the same name, or the effects of such cards, are already activated in that Chain.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
