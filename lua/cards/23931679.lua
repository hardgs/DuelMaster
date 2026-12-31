-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23931679, "Ocean Dragon Lord - Kairyu-Shin", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(If a player controls 2 or more, they must send some to the GY so they only control 1.) During your Main Phase: You can add from your Deck to your hand 1 \"Umi\", 1 \"Kairyu-Shin\" Spell/Trap, or 1 \"Sea Stealth\" Spell/Trap.",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
