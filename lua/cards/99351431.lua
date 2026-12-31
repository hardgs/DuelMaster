-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99351431, "The Secret of the Bandit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "This card can only be activated during Main Phase 1. Select 1 face-up monster on the field. Each time the selected monster inflicts Battle Damage to your opponent's Life Points this turn, your opponent discards 1 random card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
