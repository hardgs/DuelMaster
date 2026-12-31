-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90176467, "Neiroy, the Dream Mirror Traitor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Neiroy, the Dream Mirror Disciple\" from your Deck to your hand, then you can make this card become LIGHT.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "neiroy, the dream mirror disciple" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 other \"Dream Mirror\" monster; choose 1 \"Dream Mirror\" monster from your Deck with a different Level than the Tributed monster, add 1 \"Dream Mirror of Joy\" or 1 \"Dream Mirror of Terror\" from your Deck to your hand that is mentioned on that chosen monster, and Special Summon that cho",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "dream mirror" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dream mirror of joy", "dream mirror of terror" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
