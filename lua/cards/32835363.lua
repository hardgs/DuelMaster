-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32835363, "Cracking", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "Once per turn, when a monster(s) is sent from the field to the Graveyard by a card effect: Inflict 800 damage to the owner of the monster(s).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
