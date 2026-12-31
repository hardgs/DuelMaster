-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19312169, "Talisman of Trap Sealing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Talisman of Trap Sealing",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is face-up on the field, Trap Cards cannot be activated and the effects of face-up Trap Cards on the field are negated. When \"Sealmaster Meisei\" is removed from the field, destroy this card.",
    props = { "negate_traps" },
  }
end)
