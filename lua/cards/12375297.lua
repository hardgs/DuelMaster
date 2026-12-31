-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12375297, "Elfnote Power Patron", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During the Main Phase (Quick Effect): You can target 1 monster in your center Main Monster Zone; increase its Level by 3 (until the end of this turn), then immediately after this effect resolves, you can Synchro Summon 1 \"Elfnote\" Synchro Monster or 1 \"Junora the Power Patron of Tuning\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 3, dur = "end_turn" })
      kit.op(g, { op = "extraSummon", kind = "synchro", sel = { t = "search", who = "me", where = "extra", filter = { names = { "elfnote", "junora the power patron of tuning" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY as Synchro Material: You can add 1 \"Elfnote\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "elfnote" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
