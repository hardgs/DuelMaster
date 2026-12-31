-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76978105, "Evil HERO Infernal Rider", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 \"Dark Fusion\" from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "dark fusion" }, isFusion = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card and 4 other monsters from your GY; Set 1 \"Super Polymerization\" from your Deck, also you cannot Special Summon (except \"HERO\" monsters), but you can Fusion Summon monsters that must be Special Summoned with \"Dark Fusion\", using other cards' effects.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super polymerization" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "These effects last until the end of your opponent's turn.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
