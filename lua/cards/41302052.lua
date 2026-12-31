-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41302052, "Trickstar Bella Madonna", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card points to no monsters: You can inflict 200 damage to your opponent for each \"Trickstar\" monster in your GY with a different name.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
