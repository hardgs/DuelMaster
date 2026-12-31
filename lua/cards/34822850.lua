-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34822850, "Void Expansion", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can Special Summon 1 \"Infernoid Token\" (Fiend-Type/FIRE/Level 1/ATK 0/DEF 0). To Special Summon an \"Infernoid\" monster using its own procedure, you can banish \"Infernoid\" monster(s) you control instead of those in the Graveyard (or any combination of both). Your oppone",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Infernoid", atk = 0, def = 0, level = 1, attribute = "FIRE" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
