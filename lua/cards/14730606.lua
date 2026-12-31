-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14730606, "Ivy Shackles", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this face-up card you control is destroyed and sent to your Graveyard by an opponent's card effect: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
