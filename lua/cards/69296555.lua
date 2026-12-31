-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69296555, "Array of Revealing Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Declare 1 Type of monster. Any monster of the declared Type cannot declare an attack during the turn it is Normal Summoned, Flip Summoned or Special Summoned.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
