-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23299957, "Vehicroid Connection Zone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Vehicroid Connection Zone",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Fusion Summon 1 \"Vehicroid\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Materials, and if you do, it cannot be destroyed by card effects, and its effects cannot be negated.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "vehicroid" }, kind = "monster" }, t, g) end,
  }
end)
