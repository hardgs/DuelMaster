-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84281045, "Vaylantz Wave - Master Phase", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a card in the Monster Zone moves to another Monster Zone (except during the Damage Step): You can activate 1 of these effects; \u{25cf} Level 5 or higher \"Vaylantz\" monsters you currently control gain 1200 ATK until the end of this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send this face-up card from the Spell & Trap Zone to the GY, then target 1 Effec" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
