-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92065772, "Numbing Grub in the Ice Barrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, select 1 unused Main Monster Zone.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
