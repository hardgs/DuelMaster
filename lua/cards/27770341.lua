-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27770341, "Super Rejuvenation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the End Phase of the turn this card was activated, draw a number of cards equal to the combined number of Dragon monsters you discarded or Tributed from your hand or field this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
