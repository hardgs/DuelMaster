-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43455065, "Magical Spring", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Draw a number of cards equal to the number of face-up Spell/Trap Cards your opponent controls, then discard a number of cards equal to the number of face-up Spell/Trap Cards you control. Until the end of your opponent's next turn after this card resolves, Spell/Trap Cards your opponent controls cann",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spelltrap", faceUp = true } })
    end,
  }
end)
