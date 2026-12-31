-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25614410, "Legacy of a HERO", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Return 2 Fusion Monsters from your Graveyard to the Extra Deck that list a \"HERO\" monster as Material; draw 3 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
