-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82841979, "Yamato-no-Kami", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle, you can destroy 1 Spell or Trap Card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
