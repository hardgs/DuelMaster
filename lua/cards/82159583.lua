-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82159583, "Clown Crew Biancaviso", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Tribute Summoned: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Biancaviso\" once per turn); \u{25cf} Draw cards equal to the number of monsters Tributed.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate the effects of face-up cards your opponent controls, equal to the number " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's Main Phase, you can (Quick Effect): Immediately after this effect resolves, Tribute Summon 1 monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
