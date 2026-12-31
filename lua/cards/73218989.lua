-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73218989, "Black-Winged Assault Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time your opponent activates a monster effect, place 1 Black Feather Counter on this card when that effect resolves, and if you do, inflict 700 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 700, who = "opponent" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can Tribute this card with 4 or more Black Feather Counters on it; destroy all cards on the field.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
