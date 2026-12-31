-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5779502, "Underdog", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your turn, negate the effects of all face-up monsters your opponent controls. During your opponent's turn, negate the effects of all face-up monsters you control.",
    condition = function(g) return g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
