-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69840739, "Artifact Durendal", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "you can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When a monster effect is activated on the field OR when a Normal Spell/Trap Card", "You can detach 1 Xyz Material from this card; each player with a hand shuffles t" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
