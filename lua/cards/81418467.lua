-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81418467, "Primite Imperial Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your opponent's Main Phase (Quick Effect): You can reveal this card in your hand; immediately after this effect resolves, Normal Summon 1 \"Primite\" monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tribute Summoned: You can apply these effects in sequence.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate the effects of all face-up monsters your opponent currently controls.", "Banish all monsters your opponent controls with the same Type or Attribute as a " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
