-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98259197, "Ojamuscle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Ojamuscle",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "(This card is always treated as a \"Ojama\" card.)\nSelect 1 face-up \"Ojama King\". Destroy all \"Ojama\" monsters on the field, except the selected \"Ojama King\". It gains 1000 ATK for each monster destroyed this way.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { kind = "monster" } }, g) end },
  }
end)
