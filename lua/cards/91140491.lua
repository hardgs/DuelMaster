-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91140491, "Seraphim Papillion", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains 200 ATK for each counter on it. You can only use 1 of the following effects of \"Seraphim Papillion\" per turn, and only once that turn.\n\u{25cf} If this card is Link Summoned: Place 1 counter on this card for each Insect monster used as its Link Material.\n\u{25cf} (Quick Effect): You can remove 1 counter fro",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      kit.op(g, { op = "counter", mode = "add", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "counter", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Insect", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
