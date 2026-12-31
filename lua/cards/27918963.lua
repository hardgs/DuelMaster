-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27918963, "Yosen Training Grounds", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Yosenju\" monster(s) is Normal or Special Summoned, place 1 Yosen Counter on this card. You can remove any number of Yosen Counters from this card; apply this effect, depending on the number of Yosen Counters removed. You can only use this effect of \"Yosen Training Grounds\" once per turn",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Yosen", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { " once per turn.\n\u{25cf} 1 counter: all " }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "yosenju" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
