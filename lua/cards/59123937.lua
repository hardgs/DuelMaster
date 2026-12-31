-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59123937, "D/D Vice Typhon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can Tribute 1 \"D/D\" monster; Special Summon 1 Level 7 \"D/D/D\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "d/d" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "d/d/d" }, kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card is in the GY because it was sent there this turn: You can Fusion Summon 1 Level 8 or higher \"D/D/D\" Fusion Monster from your Extra Deck, by banishing Fusion Materials listed on it from your GY, including this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d/d" }, kind = "monster", levelMin = 8, isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "grave", filter = { isFusion = true, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
