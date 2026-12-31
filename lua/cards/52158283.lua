-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52158283, "Chronomaly Colossal Head", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your Graveyard to target 1 Level 3 or higher Attack Position monster on the field; change it to face-up or face-down Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", levelMin = 3 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
