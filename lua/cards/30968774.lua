-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30968774, "Swap Cleric", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Link Material: You can have that Link Monster lose 500 ATK, then draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
