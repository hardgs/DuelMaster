-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64626565, "Dark Ceruvim Irisfil", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can activate this effect; during the Battle Phase of this turn, Xyz Monsters you control gain ATK equal to their Rank x 100.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
