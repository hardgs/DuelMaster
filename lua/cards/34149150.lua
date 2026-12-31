-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34149150, "Horned Brute Carnovorus", function(c)
  c:trigger{
    range = { "hand" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster declares an attack: You can Special Summon 1 Dinosaur monster from your hand, ignoring its Summoning conditions, also you cannot Special Summon for the rest of this turn, except Dinosaur monsters.",
    condition = function(g) return (g.attack ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
