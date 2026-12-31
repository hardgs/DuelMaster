-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14391920, "Inferno Tempest", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 2,
    event = "attack_declared",
    description = "When you take 3000 or more Battle Damage from 1 attack, you can activate this card. Remove all monsters in each player's Deck and Graveyard from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
