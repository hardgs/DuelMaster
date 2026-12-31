-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24701235, "Nikitama", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only gain this effect once per turn.) When this card is sent to the Graveyard: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
