-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93684009, "Gladiator Rejection", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent cannot target \"Gladiator Beast\" monsters you control with card effects, except during the Battle Phase. If a \"Gladiator Beast\" monster(s) is Special Summoned from your Main Deck (except during the Damage Step): You can Special Summon 1 \"Gladiator Beast\" monster from your Deck with a di",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
