-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53813120, "Radiant Typhoon Mandate", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 3 Quick-Play Spells in your GY, including a \"Radiant Typhoon\" card; apply the following effects in sequence.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "radiant typhoon" }, isQuickPlay = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Shuffle them into the Deck, then draw 1 card.", "All WIND monsters you control gain 300 ATK/DEF this turn. Once per Chain, when \"" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WIND", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "destroyed",
    description = "If this card is destroyed by the effect of \"Mystical Space Typhoon\": You can Set this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
