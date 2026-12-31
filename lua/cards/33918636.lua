-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33918636, "Superheavy Samurai Scarecrow", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no Spells/Traps in your GY: You can discard 1 monster, then target 1 \"Superheavy Samurai\" monster in your GY; Special Summon it to your zone this card points to, in Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "superheavy samurai" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
