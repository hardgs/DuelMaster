-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73977033, "Raidraptor - Booster Strix", function(c)
  c:ignition{
    range = { "hand", "grave" },
    description = "When a \"Raidraptor\" monster you control is targeted for an attack by an opponent's monster: You can banish this card from your hand; destroy the attacking monster.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
