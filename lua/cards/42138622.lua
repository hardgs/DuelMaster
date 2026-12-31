-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42138622, "Vortex of Time", function(c)
  c:quick{
    range = { "hand", "set" },
    speed = 3,
    description = "When your opponent activates a Normal or Quick-Play Spell Card or effect, or a monster effect, while you control a Zombie monster and \"Call of the Haunted\" (except during the Damage Step): Your opponent tosses a coin and their activated effect becomes the following effect.\n\u{25cf} Heads: \"Your opponent mu",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
