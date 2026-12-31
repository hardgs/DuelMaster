-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48370501, "Vylon Sigma", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack, if it is the only monster you control: You can equip 1 Equip Spell Card from your Deck to this face-up card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
