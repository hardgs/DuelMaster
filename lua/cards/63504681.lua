-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63504681, "Number 86: Heroic Champion - Rhongomyniad", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's End Phase: Detach 1 material from this card.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Cannot be destroyed by battle.", "2+: Gains 1500 ATK/DEF.", "3+: Unaffected by other cards' effects.", "4+: Your opponent cannot Normal or Special Summon monsters.", "5: Once per turn: You can destroy all cards your opponent controls." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1500, dur = "end_turn" })
      end
      if opt == 4 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 5 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
