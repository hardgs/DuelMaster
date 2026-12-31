-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71209500, "Amazoness Scouts", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Tribute this card; this turn, face-up \"Amazoness\" monsters you currently control cannot be targeted by monster effects, and cannot be destroyed by card effects.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "amazoness" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
