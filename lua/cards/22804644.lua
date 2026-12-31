-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22804644, "Doom Virus Dragon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Look at your opponent's hand, all monsters they control, and all cards they draw until the end of their 3rd turn after this effect's activation, and destroy all those monsters with 1500 or more ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", atkMin = 1500 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
