-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51371017, "Princess of Tsurugi", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Inflict 500 damage to your opponent for each Spell and Trap Card on your opponent's side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
