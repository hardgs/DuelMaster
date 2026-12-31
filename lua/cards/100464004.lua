-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100464004, "Triad Proteus", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can discard 1 card; this card gains this effect based on the discarded card's type (Monster, Spell, Trap).",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Gains 800 ATK.", "Spell: If a monster(s) you control would be destroyed by card effect, you can de", "Trap: Once per turn, if a monster(s) is Special Summoned to a zone(s) this card " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
