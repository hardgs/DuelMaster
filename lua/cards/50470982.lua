-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50470982, "The Paths of Destiny", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Both players toss a coin once. If a player's result is Heads, they gain 2000 Life Points, and if their result is Tails, they take 2000 damage.",
    operation = function(g)
      if g:random(2) == 0 then
      else
        kit.op(g, { op = "damage", who = "me", n = 2000 })
      end
    end,
  }
end)
