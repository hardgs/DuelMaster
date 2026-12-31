-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62315111, "Alien Hunter", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster with an A-Counter by battle, it can attack once again in a row.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
