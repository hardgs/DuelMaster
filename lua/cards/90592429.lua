-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90592429, "Vylon Filament", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Vylon\" monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "vylon" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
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
