-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99792080, "Phantasos, the Dream Mirror Foe", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned by the effect of a \"Dream Mirror\" monster: This card can attack directly this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main or Battle Phase, if \"Dream Mirror of Joy\" is in a Field Zone (Quick Effect): You can Tribute this card; Special Summon 1 \"Phantasos, the Dream Mirror Friend\" from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "phantasos, the dream mirror friend" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
