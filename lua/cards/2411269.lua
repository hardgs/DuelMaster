-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2411269, "Agave Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can apply these effects in sequence, depending on the Types of monsters in the GYs (skip over any that do not apply).",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Inflict 100 damage to your opponent for each Dragon.", "This card gains 200 ATK for each Dinosaur.", "All monsters your opponent currently controls lose 300 ATK for each Sea Serpent.", "You gain 400 LP for each Wyrm." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 100, who = "opponent" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
      end
    end,
  }
end)
