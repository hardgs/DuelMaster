-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51355346, "Gaia Soul the Combustible Collective", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute up to 2 Pyro-Type monsters; this card gains 1000 ATK for each.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Pyro", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "monster" },
    description = "During the End Phase: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
