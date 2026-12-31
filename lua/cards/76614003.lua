-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76614003, "Dark Tinker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "sent_to_grave",
    description = "When this card you control is sent to the Graveyard, look at the top card of your Deck. Return that card to either the top or the bottom of the Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
