-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49389190, "Ikelos, the Dream Mirror Sprite", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned by the effect of a \"Dream Mirror\" monster: You can add 1 \"Dream Mirror\" card from your Deck to your hand, except \"Ikelos, the Dream Mirror Sprite\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dream mirror" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main or Battle Phase, if \"Dream Mirror of Terror\" is in a Field Zone (Quick Effect): You can Tribute this card; Special Summon 1 \"Ikelos, the Dream Mirror Mara\" from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ikelos, the dream mirror mara" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
