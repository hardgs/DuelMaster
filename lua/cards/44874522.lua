-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44874522, "Ancient Gear Reactor Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card that was Tribute Summoned by Tributing an \"Ancient Gear\" monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card attacked: You can destroy 1 Spell/Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
