-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35183853, "Bujin Regalia - The Mirror", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "At the start of your Main Phase 1, if your opponent controls more monsters than you do and you control a Beast-Warrior-Type \"Bujin\" monster: Until the end of your opponent's next turn, Spell/Trap Cards, and their effects, cannot be activated.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
