-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35787450, "Eternal Dread", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Place 2 Clock Counters on each \"Clock Tower Prison\".",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Clock", n = 2, sel = { t = "cards", who = "both", where = "field", filter = { names = { "clock tower prison" } }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
