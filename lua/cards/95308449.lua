-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95308449, "Final Countdown", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 2000 Life Points. After 20 turns have passed (counting the turn you activate this card as the 1st turn), you win the Duel.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
