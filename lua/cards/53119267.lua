-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53119267, "Magical Thorn", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "When your opponent's card(s) in their hand are discarded to the Graveyard, inflict 500 points of damage to their Life Points for each card that was discarded.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
