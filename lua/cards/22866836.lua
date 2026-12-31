-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22866836, "Spin Turn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 EARTH Machine Xyz Monster you control in Attack Position and 1 monster ", "Target 1 EARTH Machine Xyz Monster you control in Defense Position and 1 Spell/T" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
