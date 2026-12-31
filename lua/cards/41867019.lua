-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41867019, "Mayakashi Mayhem", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a Zombie Synchro Monster(s) is Special Summoned, except from the Extra Deck, even during the Damage Step: You can apply 1 of the following effects. You cannot apply that same effect of \"Mayakashi Mayhem\" for the rest of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card.", "Set 1 \"Mayakashi\" Spell/Trap directly from your Deck, except \"Mayakashi Mayhem\".", "Send the 1 monster with the lowest ATK your opponent controls to the GY (your ch", "Inflict 800 damage to your opponent." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mayakashi" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 4 then
        kit.op(g, { op = "damage", n = 800, who = "opponent" })
      end
    end,
  }
end)
