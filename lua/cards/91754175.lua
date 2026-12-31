-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91754175, "Caninetaur", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "battle_started",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card battles an opponent's monster, during damage calculation (in either player's turn): You can send 1 Beast, Beast-Warrior, or Winged Beast-Type monster from your hand or Deck to the Graveyard, and if you do, this card gains ATK equal to the sent monster's Level x 100, until the end of the",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
