-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17328157, "Speedroid Horse Stilts", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 4 or lower \"Speedroid\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "speedroid" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, except the turn this card was sent to the Graveyard: You can banish this card from your Graveyard; send 1 WIND monster from your Deck to the Graveyard.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
