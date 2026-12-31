-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70054514, "Darksea Float", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card on the field is destroyed by a card effect and sent to the Graveyard, the owner of this card draws 1 card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
