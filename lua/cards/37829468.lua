-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37829468, "Rai-Jin", function(c)
  c:continuous{
    range = { "monster" },
    description = "All LIGHT monsters you control gain 100 ATK for each LIGHT monster in your Graveyard.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "LIGHT", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase, destroy 1 LIGHT monster you control.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
