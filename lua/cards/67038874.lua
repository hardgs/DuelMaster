-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67038874, "Scrap Mind Reader", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Destroy that monster and Special Summon this card from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
