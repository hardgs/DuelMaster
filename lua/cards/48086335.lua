-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48086335, "Artifact Failnaught", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell Card.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned during your opponent's turn: You can target 1 \"Artifact\" monster in your Graveyard; Set that target in your Spell & Trap Zone as a Spell Card.",
    condition = function(g) return kit.self_ok(g, "card") and (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "artifact" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
