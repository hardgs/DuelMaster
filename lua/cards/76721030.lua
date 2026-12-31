-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76721030, "Tyrant's Tirade", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 2 monsters. Effects of Effect Monsters that activate in the hand or on the field cannot be activated.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
