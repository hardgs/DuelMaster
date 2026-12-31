-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98745000, "Mystical Knight of Jackal", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys 1 monster on your opponent's side of the field and sends it to your opponent's Graveyard as a result of battle, you can then return the card to the top of your opponent's Deck.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
