-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5257687, "Jowls of Dark Demise", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Take control of 1 monster on your opponent's side of the field until the end of the turn that this card's effect is activated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
