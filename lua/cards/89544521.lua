-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89544521, "Deskbot Jet", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains 500 ATK and DEF for each \"Deskbot\" card on the field. You can only use 1 of the following effects of \"Deskbot Jet\" per turn, and only once that turn.\n\u{25cf} You can target 1 \"Deskbot\" card you control; destroy it, and if you do, Special Summon 1 \"Deskbot\" monster from your Deck.\n\u{25cf} You can",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "deskbot" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
