-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75539614, "Psychic Blade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay LP in multiples of 100 (max. 2000); equip this card to a monster. It gains that much ATK and DEF. You can only activate 1 \"Psychic Blade\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
