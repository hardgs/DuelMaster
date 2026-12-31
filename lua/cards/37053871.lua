-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37053871, "Astral Barrier", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "If your opponent's monster attacks a monster you control: You can make the attack a direct attack instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
