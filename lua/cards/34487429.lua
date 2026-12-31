-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34487429, "Ancient City - Rainbow Ruins", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You must have this many \"Crystal Beast\" cards in your Spell & Trap Card Zone to activate and to resolve these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: This card cannot be destroyed by card effects.", "2+: Once per turn (including the opponent's) you can halve the Battle Damage you", "3+: During either player's turn, when a Spell/Trap Card is activated: You can se", "4+: Once per turn, during your Main Phase: You can draw 1 card.", "5: Once per turn, during your Main Phase: You can target 1 \"Crystal Beast\" card " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 4 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 5 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
