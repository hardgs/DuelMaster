-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65475294, "The Unfriendly Amazon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Tribute 1 of your monsters on the field (excluding this monster) during each of your Standby Phases. If you do not, this card is destroyed.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
