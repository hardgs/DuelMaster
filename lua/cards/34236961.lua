-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34236961, "Ante", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each Player reveals 1 card from their hand. If one card is higher Level than the other, the card with the lower Level is sent to the Graveyard, and the player who revealed it takes 1000 damage. (Non-Monster Cards are treated as Level 0.)",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
