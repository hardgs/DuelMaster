-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80529459, "Scrap Raptor", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster you control; destroy it, also, during your Main Phase this turn, you can Normal Summon 1 \"Scrap\" monster in addition to your Normal Summon/Set.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by the effect of a \"Scrap\" card and sent to your GY: You can add 1 \"Scrap Factory\" or 1 non-Tuner \"Scrap\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "scrap factory", "scrap" }, kind = "monster", nonTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
