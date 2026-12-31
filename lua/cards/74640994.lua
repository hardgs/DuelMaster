-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74640994, "Subterror Final Battle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of these effects, also, after that, Set this card face-down instead of sending it to the GY.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change 1 Set \"Subterror\" monster on the field to face-up Attack or Defense Posit", "Change 1 face-up \"Subterror\" monster on the field to face-down Defense Position.", "ATK/DEF of 1 \"Subterror\" monster on the field become equal to its combined origi", "This turn, activated effects of \"Subterror\" cards cannot be negated." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "subterror" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
end)
