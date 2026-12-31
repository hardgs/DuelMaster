-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34472920, "Honeybot", function(c)
  c:ignition{
    range = { "monster" },
    description = "Neither player can target monsters this card points to with card effects, and those monsters cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
