-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40267580, "Brain Jacker", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Equip this card to a monster on your opponent's side of the field and treat it as an Equip Card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
