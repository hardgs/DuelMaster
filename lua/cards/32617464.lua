-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32617464, "Tri-Gate Wizard", function(c)
  c:ignition{
    range = { "monster" },
    description = "This card gains these effects based on the number of monsters co-linked to this card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: If a monster co-linked to this card battles your opponent's monster, any bat", "2+: Once per turn: You can target 1 card on the field; banish it.", "3: Once per turn, when a card or effect is activated (Quick Effect): You can neg" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "negate" })
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
