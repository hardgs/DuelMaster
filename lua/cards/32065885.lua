-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32065885, "Heartfelt Appeal", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you take battle damage from your opponent's direct attack: Take control of the 1 face-up monster your opponent controls with the highest DEF, until your next End Phase. (If it's a tie, you get to choose.) Its effects are negated, also it cannot declare an attack.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
