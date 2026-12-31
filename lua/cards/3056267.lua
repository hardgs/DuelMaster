-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3056267, "Invader of the Throne", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Select 1 monster on your opponent's side of the field and switch control of it with this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
