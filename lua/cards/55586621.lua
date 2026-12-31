-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55586621, "Fortune Lady Dark", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your Standby Phases, increase the Level of this card by 1 (max 12).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When a face-up \"Fortune Lady\" monster you control destroys an opponent's monster by battle and sends it to the Graveyard, you can select and Special Summon 1 \"Fortune Lady\" monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "fortune lady" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
