-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61231400, "Pyrotech Mech - Shiryu", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card with 1 Tribute.",
    operation = function(g)
      kit.op(g, { op = "tributeSummon", sel = { t = "self" }, tributes = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props = { "piercing" },
  }
end)
