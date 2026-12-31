-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72329844, "Spright Sprind", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can send 1 Level 2 monster from your Deck to the GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster", level = 2 }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If another monster is Special Summoned while this card is on the field (except during the Damage Step): You can detach 1 material from an Xyz Monster you control, then target 1 monster on the field; return it to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
