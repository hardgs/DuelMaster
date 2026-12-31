-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24661486, "Cold Enchanter", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 card to target 1 face-up monster on the field; place an Ice Counter on that target.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Ice", n = 1, sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Ice Counter on the field.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
