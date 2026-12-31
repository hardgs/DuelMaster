-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45974017, "Dark Contract with the Yamimakai", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Take 1000 damage.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
