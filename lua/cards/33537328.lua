-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33537328, "Earthbound Immortal Cusillu", function(c)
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
end)
