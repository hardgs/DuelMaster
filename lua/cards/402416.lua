-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(402416, "Obliterate!!! Blaze", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "One Level 10 or higher monster on the field with \"Exodia\" in its original name gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can pay half your LP; destroy as many cards in the Spell & Trap Zones as pos", "If this card attacks a Defense Position monster, inflict piercing battle damage " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
