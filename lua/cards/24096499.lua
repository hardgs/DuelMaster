-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24096499, "Valerifawn, Mystical Beast of the Forest", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 card, then target 1 Level 2 or lower Beast monster in your GY, except \"Valerifawn, Mystical Beast of the Forest\"; Special Summon it in Attack Position or face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "valerifawn, mystical beast of the forest" }, race = "Beast", kind = "monster", levelMax = 2 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
