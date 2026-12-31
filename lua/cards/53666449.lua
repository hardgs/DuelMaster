-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53666449, "Minerva, Scholar of the Sky", function(c)
  c:ignition{
    range = { "grave" },
    description = "Each time a Counter Trap Card is activated, immediately after it resolves, this card gains 500 ATK, and if it does, and \"The Sanctuary in the Sky\" is on the field, add 1 Counter Trap with a different name from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
