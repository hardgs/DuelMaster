-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88279736, "Robbin' Goblin", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a monster you control inflicts Battle Damage to your opponent, your opponent discards 1 random card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
