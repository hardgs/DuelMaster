-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25524823, "Gravekeeper's Oracle", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 3 monsters or 1 \"Gravekeeper's\" monster to Tribute Summon (but not Set) this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "gravekeeper's" }, kind = "monster" }, n = { min = 1, max = 3 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "When this card is Tribute Summoned: You can activate any of these effects, and resolve in sequence, up to the number of \"Gravekeeper's\" monsters Tributed for its Summon; \u{25cf} This card gains ATK equal to the combined Levels that all monsters Tributed for its Tribute Summon had on the field x 100.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy all Set monsters your opponent controls.", "All monsters your opponent currently controls lose 2000 ATK/DEF." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -2000, dur = "end_turn" })
      end
    end,
  }
end)
