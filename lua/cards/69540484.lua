-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69540484, "Kashtira Birth", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can Special Summon 1 of your non-Xyz \"Kashtira\" monsters that is banished or in your GY. If your opponent activates a Spell Card or effect, and you control a \"Kashtira\" monster: You can target 3 cards in your opponent's GY; banish them, face-down.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn and #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "kashtira" }, kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
