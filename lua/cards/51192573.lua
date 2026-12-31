-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51192573, "Cosmic Horror Gangi'el", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If you're Tributing a monster on your side of the field that is owned by your opponent, this card can be Normal Summoned with 1 Tribute. Once per turn, you can place 1 A-Counter on a monster on your opponent's side of the field. (If a monster with an A-Counter battles an \"Alien\" monster, it loses 30",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "A", n = 1, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
end)
