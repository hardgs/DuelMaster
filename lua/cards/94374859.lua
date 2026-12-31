-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94374859, "Hard-sellin' Zombie", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster you control inflicts Battle Damage to your opponent, select 1 card from your opponent's Graveyard and return it to the bottom of their Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
