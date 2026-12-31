-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71331215, "War Rock Ordeal", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Place 3 counters on it. When your \"War Rock\" monster destroys an opponent's monster by battle and sends it to their GY: You can remove 1 counter from this card, and if you do, draw 1 card. If the last counter has been removed by this effect, send this card to the GY.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 3, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
