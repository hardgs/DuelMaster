-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19089195, "Sea Stealth Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When this card is activated: You can activate 1 \"Umi\" from your hand or GY. While \"Umi\" is on the field, this face-up card gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn: You can banish 1 WATER monster you control until the End Phase; t", "At the start of the Damage Step, if your WATER monster whose original Level is 5" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
