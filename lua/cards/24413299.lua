-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24413299, "The Suppression Pluto", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can declare 1 card name; look at your opponent's hand, then if they have the declared card in their hand, apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take control of 1 monster your opponent controls.", "Destroy 1 Spell/Trap Card your opponent controls, then you can Set the destroyed" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
