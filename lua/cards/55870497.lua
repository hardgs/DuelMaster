-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55870497, "Burning Bamboo Sword", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "phase_start",
    description = "If you activate a \"Bamboo Sword\" card while this card is already face-up in your Spell & Trap Zone: You can skip your opponent's next Main Phase 1.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
