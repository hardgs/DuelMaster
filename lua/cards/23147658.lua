-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23147658, "Weathering Soldier", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or sent to the GY by a card effect: You can add 1 \"Fossil Fusion\", or 1 card that specifically lists \"Fossil Fusion\" in its text except \"Weathering Soldier\", from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fossil fusion", "weathering soldier" }, isFusion = true, exclude = "weathering soldier" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: This card loses 600 ATK.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
end)
