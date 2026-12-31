-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97240499, "Orphebull the Harmonious Bullfighter Bard", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle, after damage calculation: You can banish that opponent's monster.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
