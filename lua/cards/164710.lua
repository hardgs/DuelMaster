-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(164710, "Mischief of the Gnomes", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This turn, reduce the Levels of all monsters in each player's hand by 1 (even after they are Summoned/Set).",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can banish this card from the Graveyard; this turn, reduce the Levels of all monsters in each player's hand by 1 (even after they are Summoned/Set).",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
