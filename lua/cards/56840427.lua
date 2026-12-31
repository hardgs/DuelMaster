-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56840427, "Number C39: Utopia Ray", function(c)
  c:ignition{
    range = { "monster" },
    description = "(Xyz Materials attached to that monster also become Xyz Materials on this card.) You can detach 1 Xyz Material from this card; it gains 500 ATK and 1 monster your opponent controls loses 1000 ATK, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = -1000, dur = "end_turn" })
    end,
  }
end)
