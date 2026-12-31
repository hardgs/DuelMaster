-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1621413, "Dark Requiem Xyz Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card has \"Dark Rebellion Xyz Dragon\" as material, it gains these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn: You can detach 1 material from this card, then target 1 face-up m", "When your opponent activates a monster effect (Quick Effect): You can detach 1 m" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "negate", destroy = true })
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
