-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3160805, "Exchange of Night and Day", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can activate 1 of these effects; \u{25cf} Send 1 LIGHT Warrior-Type monster from your hand to the Graveyard, then add 1 DARK Warrior-Type monster from your Deck to your hand, with the same Level the sent monster had in your hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 DARK Warrior-Type monster from your hand to the Graveyard, then add 1 LIG" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { race = "Warrior", attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Warrior", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
