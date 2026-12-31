-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25857977, "D/D/D Vice King Requiem", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target any number of \"Dark Contract\" cards you control; destroy them, and if you do, Special Summon this card from your Pendulum Zone, then you can increase or decrease its Level by the number destroyed.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "field", who = "me", filter = { names = { "dark contract" } } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn: You can target 1 card on the field; shuffle 1 \"Dark Contract\" car" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "dark contract" } }, n = { min = 1, max = 1 } }, pos = "shuffle" })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
