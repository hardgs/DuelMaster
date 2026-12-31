-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2088870, "Worm Victory", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Destroy all face-up monsters on the field, except Reptile-Type \"Worm\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 500 ATK for each Reptile-Type \"Worm\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 500 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "worm" }, race = "Reptile", kind = "monster" } }, g) end },
  }
end)
