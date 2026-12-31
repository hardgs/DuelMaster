-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75434695, "Elemental HERO Woodsman", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can add 1 \"Polymerization\" from your Deck or Graveyard to your hand.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
