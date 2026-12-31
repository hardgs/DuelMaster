-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13382806, "Silvervine Senri", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card, then target 1 Level 2 monster in your GY, except \"Silvervine Senri\"; Special Summon it, then you can Special Summon 1 Level 2 monster from your hand with a different Attribute than the monster Special Summoned by this effect.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "silvervine senri" }, kind = "monster", level = 2 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", level = 2 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
