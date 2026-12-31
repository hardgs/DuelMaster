-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41554273, "Dinomist Rush", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Dinomist Rush",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Special Summon 1 \"Dinomist\" monster from your Deck, and if you do, it is unaffected by other cards' effects, also destroy it during the End Phase.",
    props = { "indestructible_effect" },
  }
end)
