-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34541863, "\"A\" Cell Breeding Device", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, put 1 A-Counter on 1 face-up monster your opponent controls.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
