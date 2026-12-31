-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44072894, "Supply", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Return 2 Fusion-Material monsters that were sent to the Graveyard as a result of a Fusion Summon to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "grave", filter = { kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
end)
