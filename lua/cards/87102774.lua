-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87102774, "Golden Ladybug", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can reveal this card in your hand, and it will remain revealed until the end of this turn; gain 500 LP.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
