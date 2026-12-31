-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64038662, "Variable Form", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 2 face-up \"Inzektor\" monsters you control; equip one to the other.", "Target 1 \"Inzektor\" monster you control that is an Equip Card; Special Summon th" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
