-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64207696, "Performapal Gold Fang", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if your \"Performapal\" monster destroys an opponent's monster by battle: Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: All \"Performapal\" monsters you currently control gain 200 ATK until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "performapal" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
