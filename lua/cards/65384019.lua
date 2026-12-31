-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65384019, "Alchemy Cycle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "The original ATK of all face-up monsters you control becomes 0, until the End Phase. Each time a monster that had its original ATK reduced to 0 by this effect is destroyed by battle and sent to the Graveyard, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
