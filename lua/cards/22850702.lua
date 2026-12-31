-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22850702, "Chaos Angel", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can target 1 card on the field; banish it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "This card gains these effects based on the original Attributes of materials used for its Synchro Summon.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "LIGHT: Synchro Monsters you control are unaffected by monster effects activated ", "DARK: Monsters you control cannot be destroyed by battle." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
    end,
  }
end)
