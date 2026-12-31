-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15294090, "Destiny Mirage", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "destroyed",
    mandatory = true,
    description = "When a \"Destiny HERO\" monster you control is destroyed and sent to the Graveyard by an opponent's card effect: Special Summon, to your side of the field, all \"Destiny HERO\" monsters that were destroyed and sent to either Graveyard this turn.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
