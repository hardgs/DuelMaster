-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24874630, "Fiend's Sanctuary", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Metal Fiend Token\" (Fiend/DARK/Level 1/ATK 0/DEF 0). It cannot attack. Your opponent takes any battle damage you would have taken from battles involving it.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Metal Fiend", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase, pay 1000 LP or destroy this Token.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
