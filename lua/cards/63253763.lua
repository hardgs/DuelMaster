-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63253763, "Alien Overlord", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can remove 2 A-Counters from anywhere on the field to Special Summon this card from your hand.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 2, sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(If a monster with an A-Counter battles an \"Alien\" monster, it loses 300 ATK and DEF for each A-Counter during damage calculation only.) You can only control 1 \"Alien Overlord\".",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = -300, dur = "end_turn" })
    end,
  }
end)
