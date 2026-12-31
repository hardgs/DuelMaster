-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71983925, "Talisman of Spell Sealing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "While this card is face-up on the field, Spell Cards cannot be activated and the effects of face-up Spell Cards on the field are negated. When \"Sealmaster Meisei\" is removed from the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
