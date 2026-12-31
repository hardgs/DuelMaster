-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89928517, "Two-for-One Team", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can make both players show 1 card from their hands, and if both the shown cards are the same type of card, apply 1 of these effects, depending on the type.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Each player can Special Summon their monster.", "Spell: Each player draws 2 cards.", "Trap: Each player sends exactly 2 cards from their Deck to their GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 2, who = "both" })
      end
    end,
  }
end)
