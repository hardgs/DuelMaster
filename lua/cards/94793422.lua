-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94793422, "Rod of the Mind's Eye", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "activated",
    description = "If a monster equipped with this card inflicts Battle Damage to your opponent, the damage becomes 1000 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
