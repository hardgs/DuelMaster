-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1804528, "Dark Coffin", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this face-down card is destroyed and sent to the Graveyard, your opponent selects and executes 1 of the following effects: \u{25cf} Discard 1 random card in their hand.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Select 1 monster on their side of the field and destroy it." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
