-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8445808, "Maiden in Love", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card battled an opponent's monster: You can activate 1 of these effects; \u{25cf} Place 1 Maiden Counter on 1 face-up monster your opponent controls.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take control of 1 monster your opponent controls with a Maiden Counter." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
      end
    end,
  }
end)
