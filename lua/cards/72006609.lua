-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72006609, "Mekk-Knight of the Morning Star", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can discard 1 \"Mekk-Knight\" monster or 1 \"World Legacy\" card; add 1 \"World Legacy\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "mekk-knight", "world legacy" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "world legacy" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
