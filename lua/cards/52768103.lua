-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52768103, "KA-2 Des Scissors", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card destroys a monster and sends it to the Graveyard as a result of battle, inflict damage to your opponent's Life Points equal to the Level of the destroyed monster x 500 points.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
