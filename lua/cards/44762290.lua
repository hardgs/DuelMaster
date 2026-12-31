-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44762290, "Opti-Camouflage Armor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Opti-Camouflage Armor",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "You can only equip this card to a Level 1 monster. A monster equipped with this card can attack your opponent's Life Points directly.",
    props = { "direct_attack" },
  }
end)
