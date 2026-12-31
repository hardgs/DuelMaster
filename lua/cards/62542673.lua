-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62542673, "Destiny HERO - Doom Overlord", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can target 1 monster your opponent controls; banish it until the next Standby Phase.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Destiny HERO\" monster from your Deck to the GY; add 1 \"Clock Tower Prison\" or \"Dark City at Midnight\" from your Deck or GY to your hand, also you cannot Special Summon for the rest of this turn, except DARK \"HERO\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "destiny hero" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "clock tower prison", "dark city at midnight" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
