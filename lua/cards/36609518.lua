-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36609518, "Evil\u{2605}Twin Lil-la", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned and you control a \"Ki-sikil\" monster: You can target 1 card on the field; destroy it.",
    condition = function(g) return kit.self_ok(g, "card") and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "ki-sikil" }, kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if you do not control a \"Ki-sikil\" monster (Quick Effect): You can Special Summon 1 \"Ki-sikil\" monster from your GY, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Fiend monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "ki-sikil" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
