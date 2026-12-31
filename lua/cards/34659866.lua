-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34659866, "Darksea Rescue", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is used for a Synchro Summon and sent to the Graveyard, the owner of this card draws 1 card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
