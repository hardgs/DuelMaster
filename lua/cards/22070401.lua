-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22070401, "Starving Venemy Lethal Dose Dragon", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can place 1 Venemy Counter on each face-up monster your opponent controls.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Venemy", n = 1, sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All monsters on the field, except DARK Dragon monsters, lose 200 ATK for each Venemy Counter on the field.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return kit.matches({ race = "Dragon", attribute = "DARK", kind = "monster" }, t, g) end,
  }
  c:continuous{
    range = { "monster" },
    description = "All monsters on the field, except DARK Dragon monsters, lose 200 ATK for each Venemy Counter on the field.",
    stat = { atk = -200 },
    appliesTo = function(g, t) return kit.matches({ race = "Dragon", attribute = "DARK", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can negate the effects of all face-up monsters your opponent currently controls, until the end of this turn.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
