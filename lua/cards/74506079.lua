-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74506079, "Worm Zero", function(c)
  c:ignition{
    range = { "grave" },
    description = "For each Fusion Material Monster with a different name used to Fusion Summon this card, it gains 500 ATK, and also gains these effects: \u{25cf} 2+: Once per turn, you can select 1 Reptile-Type monster in your Graveyard, and Special Summon it in face-down Defense Position.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "4+: You can remove from play 1 Reptile-Type monster from your Graveyard to send ", "6+: Once per turn, you can draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
