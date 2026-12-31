-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74329404, "D - Formation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a face-up \"Destiny HERO\" monster(s) you control is destroyed, place 1 D Counter on this card for each of those monsters. When you Normal or Special Summon a monster during your Main Phase: You can send this card with 2 or more D Counters to the Graveyard; add up to 2 cards from your Deck a",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
