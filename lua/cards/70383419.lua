-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70383419, "Invoked Baybarron", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 \"Virakam, the Divine Spirit of Artifice\" or 1 \"Gamma Summon\" from your Deck to your hand, then you can banish 1 monster from either GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "virakam, the divine spirit of artifice", "gamma summon" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Fusion Monster you control; monsters your opponent currently controls lose ATK equal to the targeted monster's ATK, until the end of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
