-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2139640, "Amabie", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "At the start of your Main Phase 1: You can reveal this card in your hand; each player gains 300 LP.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
