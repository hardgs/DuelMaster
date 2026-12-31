-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58471134, "Mermail Abysspike", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned: You can discard 1 WATER monster to the Graveyard; add 1 Level 3 WATER monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WATER", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
