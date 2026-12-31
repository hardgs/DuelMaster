-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60316373, "Heraldic Beast Aberconway", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in the Graveyard: You can banish another \"Heraldic Beast Aberconway\" from your Graveyard to target 1 \"Heraldic Beast\" monster in your Graveyard; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "heraldic beast aberconway" }, race = "Beast" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "heraldic beast" }, race = "Beast", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
