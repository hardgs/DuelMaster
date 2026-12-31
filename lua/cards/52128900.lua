-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52128900, "Synchro Gift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 2 face-up monsters you control (1 Synchro Monster and 1 non-Synchro monster). Until the End Phase of this turn, reduce the ATK of the Synchro Monster to 0, and the other monster gains ATK equal to the Synchro Monster's original ATK.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
