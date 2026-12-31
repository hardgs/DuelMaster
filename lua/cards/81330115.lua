-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81330115, "Number 30: Acid Golem of Destruction", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your Standby Phase: Detach 1 Xyz Material from this card or take 2000 damage.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
