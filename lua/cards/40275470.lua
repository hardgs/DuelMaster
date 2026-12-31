-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40275470, "Jinzo - Energy Shocker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can destroy all Traps your opponent controls (if face-down, reveal it), then this card gains 300 ATK for each card destroyed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
