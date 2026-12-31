-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8687195, "Dreamsprite", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When attacked by your opponent's monster, select another 1 of your Monster Cards and designate it as the attack's target, then calculate damage.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
