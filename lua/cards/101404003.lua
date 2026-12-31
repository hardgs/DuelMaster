-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101404003, "Assault Slash Wyvern", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send to the GY, or banish, 1 \"Blue-Eyes\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a banished \"Blue-Eyes\" monster: You can Tribute this card; Special Summon 1 \"Blue-Eyes White Dragon\" or 1 monster that mentions \"Endless Darkness\", except \"Assault Slash Wyvern\", from your Deck or GY.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "blue-eyes white dragon", "endless darkness", "assault slash wyvern" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
