-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10875327, "Earthbound Immortal Aslla piscu", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is no face-up Field Spell Card on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card for attacks.",
    props = { "cannot_be_targeted" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "monster" },
    description = "When this face-up card leaves the field, except by its own effect: Destroy as many face-up monsters your opponent controls as possible, and if you do, inflict 800 damage to your opponent for each monster destroyed.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
