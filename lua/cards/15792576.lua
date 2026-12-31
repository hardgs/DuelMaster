-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15792576, "Sky Scourge Cidhels", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "If this card is Tribute Summoned by Tributing one of the following monsters from the field: You can apply that effect.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "LIGHT Fairy: Add 1 LIGHT Fairy or 1 DARK Fiend monster from your Deck to your ha", "DARK Fiend: Send 1 LIGHT Fairy monster and/or 1 DARK Fiend monster from your Dec" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fiend", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
