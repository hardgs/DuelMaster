-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21050476, "Argostars - Fierce Parthe", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "You can reveal this card in your hand; return 1 \"Argostars\" Continuous Trap you control to the hand, and if you do, Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "spelltrap", filter = { names = { "argostars" }, kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } } })
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    description = "You can banish this card you control; Set 1 Continuous Trap from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { kind = "trap", isContinuous = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
