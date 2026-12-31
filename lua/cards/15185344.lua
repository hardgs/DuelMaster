-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15185344, "Crowned Siclavee", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card destroys a monster by battle: Place 1 Crown Counter on this card, then apply this effect based on the number of Crown Counters on this card.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: It gains 400 ATK.", "2: It gains 600 ATK.", "3: Return it to the Extra Deck, and if you do, draw 3 cards." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
        kit.op(g, { op = "draw", n = 3, who = "me" })
      end
    end,
  }
end)
