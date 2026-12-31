-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57108202, "Morphtronic Remoten", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "\u{25cf} Once per turn, while in Attack Position: You can target 1 \"Morphtronic\" monster in your Graveyard; banish that target and add 1 \"Morphtronic\" monster with the same Level as the target from your Deck to your hand.\n\u{25cf} Once per turn, while in Defense Position: You can send 1 \"Morphtronic\" monster from",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "morphtronic" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
