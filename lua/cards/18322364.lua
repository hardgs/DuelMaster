-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18322364, "Big Whale", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "When this card is Tribute Summoned: You can Tribute this card; Special Summon 3 Level 3 WATER monsters from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", level = 3 }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
