-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98666339, "Dimensional Inversion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a monster(s) you own is removed from play by an opponent's effect. Special Summon 1 of those monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
