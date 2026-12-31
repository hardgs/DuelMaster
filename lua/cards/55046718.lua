-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55046718, "Vylon Component", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a \"Vylon\" monster. If it attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props = { "piercing" },
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this face-up card on the field is sent to the Graveyard: You can add 1 \"Vylon\" Spell Card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vylon" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
