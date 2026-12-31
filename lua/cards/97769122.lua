-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97769122, "Barian's Chaos Draw", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "To activate this card, you must draw it for your normal draw in your Draw Phase, reveal it, and keep it revealed until Main Phase 1. During that Main Phase: You can activate 1 of these effects; \u{25cf} Send 1 \"Seventh\" Normal Spell from your Deck to the GY; this effect becomes that Spell's effect when tha",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon up to 2 monsters from your Deck, but negate their effects, then i" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
      end
    end,
  }
end)
