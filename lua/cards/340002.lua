-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(340002, "Performapal Elephammer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    description = "When this card declares an attack: You can return all Spell and Trap Cards your opponent controls to the hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
