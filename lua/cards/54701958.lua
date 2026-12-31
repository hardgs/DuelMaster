-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54701958, "Lunalight Liger Dancer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by card effects, except \"Lunalight\" cards.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can send 1 \"Lunalight\" monster from your Extra Deck to the GY; destroy all your opponent's Special Summoned monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
