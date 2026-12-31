-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98020526, "Majestic Mirage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a face-up card you control leaves the field by your card effect, or to activate the effect of your card, and the card that left the field was \"Stardust Dragon\" or a Synchro Monster that mentioned it: You can apply 1 of the following effects, but you cannot apply that same effect of \"Majestic Mira",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 of those monsters.", "Banish 1 monster from your opponent's field or GY.", "Any damage you take this turn is halved." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
