-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94432298, "Void Launch", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    description = "During each of your Standby Phases: You can send up to 2 \"Infernoid\" monsters from your Deck to the Graveyard. If you control a monster that is not an \"Infernoid\" monster, send this card to the Graveyard.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "infernoid" }, kind = "monster" }, n = { min = 1, max = 2 } } })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
