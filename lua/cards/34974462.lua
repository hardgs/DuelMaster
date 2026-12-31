-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34974462, "Bloom Harmonist the Melodious Composer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can discard 1 card; Special Summon 2 \"Melodious\" monsters with different Levels from your Deck to your zones this card points to, in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "melodious" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
