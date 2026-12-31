-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71071546, "Orbital 7", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can Tribute this card to target 1 \"Photon\" or \"Galaxy\" monster in your Graveyard; add that target to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "photon", "galaxy" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
