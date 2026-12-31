-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3897065, "Super Vehicroid - Stealth Union", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up non-Machine monster on the field; equip that target to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Machine", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks a Defense Position monster, inflict piercing battle damage.",
    props = { "piercing" },
  }
end)
