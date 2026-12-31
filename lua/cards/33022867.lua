-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33022867, "Emperor Maju Garzett", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by Tributing 3 monsters. This card's ATK becomes the combined original ATK of the Tributed monsters. Your opponent cannot activate cards or effects during the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
