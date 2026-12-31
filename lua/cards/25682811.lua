-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25682811, "Dragunity Knight - Barcha", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned, you can select any number of Dragon-Type \"Dragunity\" monsters in your Graveyard, and equip them to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each \"Dragunity\" card equipped to this card.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { names = { "dragunity" } } }, g) end },
  }
end)
