-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36556781, "Dragunity Knight - Gormfaobhar", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Synchro Summoned: You can target 1 \"Dragunity\" Tuner in your GY; equip it to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dragunity" }, isTuner = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Equip Card you control that is equipped to this card to the GY, then target up to 2 cards in your opponent's GY; banish them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
