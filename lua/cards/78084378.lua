-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78084378, "Diplexer Chimera", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 Cyberse monster; Spell/Trap Cards, and their effects, cannot be activated during the Battle Phase of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Cyberse", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Fusion Summoned card is sent to your GY: You can target 1 \"Cynet Fusion\" and 1 Cyberse monster in your GY, except this card; add them to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "cynet fusion" }, race = "Cyberse", kind = "monster", isFusion = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
