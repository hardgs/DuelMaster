-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82361206, "Tokkosho of Ghost Destroying", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "When the equipped monster inflicts Battle Damage to your opponent, you can select up to 2 monsters in your opponent's Graveyard, and remove them from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
