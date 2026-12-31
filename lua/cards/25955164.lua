-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25955164, "Sanga of the Thunder", function(c)
  c:ignition{
    range = { "monster" },
    description = "During damage calculation in your opponent's turn, if this card is being attacked: You can target the attacking monster; make that target's ATK 0 during damage calculation only (this is a Quick Effect).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
