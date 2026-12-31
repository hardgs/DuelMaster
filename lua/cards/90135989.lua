-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90135989, "Cloudian Squall", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, place 1 Fog Counter on every face-up monster.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Fog", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
