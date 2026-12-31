-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26993374, "X-Saber Uruz", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard, you can Tribute this card to return the destroyed card to the top of its owner's Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
