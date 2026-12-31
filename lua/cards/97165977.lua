-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97165977, "Lunalight Panther Dancer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can activate this effect; for the rest of this turn, the first time each monster your opponent controls would be destroyed by battle, it is not destroyed, also this card can attack all monsters your opponent controls, twice each, this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: This card gains 200 ATK until the end of the Battle Phase.",
    stat = { atk = 200 },
  }
end)
