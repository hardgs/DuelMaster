-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58392024, "Mispolymerization", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Fusion Monster is Special Summoned. Return all face-up Fusion Monsters to their respective Extra Decks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
