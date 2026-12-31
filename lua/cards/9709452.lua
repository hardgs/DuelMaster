-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9709452, "Gaia Blaze, the Force of the Sun", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "at the end of the Battle Phase: You can target FIRE monsters in your GY up to the number of monsters this card destroyed by battle this turn; add them to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "FIRE", kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
