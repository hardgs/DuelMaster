-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12213463, "White Rose Dragon", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can Special Summon 1 \"Rose Dragon\" monster from your hand or GY, except \"White Rose Dragon\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card is sent to the GY as Synchro Material: You can send 1 Level 4 or hi" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", levelMin = 4 }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
