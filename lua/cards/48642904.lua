-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48642904, "Mesmeric Control", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "During your opponent's next turn after you activate this card, your opponent cannot change the battle positions of monsters, except with a card effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
