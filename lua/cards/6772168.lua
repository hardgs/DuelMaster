-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6772168, "Invoked Oceanus", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then target 1 Fusion Monster you control; it can attack directly this turn.",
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
