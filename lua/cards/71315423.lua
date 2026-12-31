-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71315423, "Worm Millidith", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can equip this card to a monster your opponent controls as an Equip Card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
