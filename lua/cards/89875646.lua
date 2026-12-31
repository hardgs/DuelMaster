-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89875646, "Triple Borrel Launch", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects (but you can only use each effect of \"Triple Borrel Launch\" once per turn); \u{25cf} Shuffle 1 Dragon monster from your GY into the Deck, then you can Special Summon 1 \"Rokket\" monster with a different name from your Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Shuffle 2 Dragon monsters from your GY into the Deck, then add 1 Field Spell fro", "Shuffle 3 Dragon monsters from your GY into the Deck, then shuffle up to 3 monst" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "shuffle" })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell", isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dragon", kind = "monster" }, n = { min = 3, max = 3 } }, pos = "shuffle" })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 3 } }, pos = "shuffle" })
      end
    end,
  }
end)
