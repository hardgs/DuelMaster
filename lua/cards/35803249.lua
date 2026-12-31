-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35803249, "Jinzo - Lord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Trap Cards cannot be activated and the effects of all Trap Cards on the field are negated.",
    props = { "negate_traps" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can destroy all face-up Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "trap", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Inflict 300 damage to your opponent for each card destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
