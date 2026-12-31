-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80461466, "Great Mammoth of the Netherworld", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned and you control \"Call of the Haunted\" or a Zombie monster, except \"Great Mammoth of the Netherworld\": You can target 1 card on the field; destroy it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gains 1000 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
    end,
  }
end)
