-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91623717, "Chain Strike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only as Chain Link 2 or higher; inflict 400 damage to your opponent times the Chain Link number of this card. You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
