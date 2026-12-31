-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26841274, "D-Fusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "D-Fusion",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters you control as Fusion Material, and if you do, it cannot be destroyed by battle or card effects this turn. Only \"Destiny HERO\" monsters can be used as Fusion Material for a Fusion Summon using this card's effect.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
