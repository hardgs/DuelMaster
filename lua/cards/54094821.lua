-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54094821, "Ritual Buster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Ritual Monster is Ritual Summoned. Your opponent cannot activate any Spell or Trap Cards or use their effects until your next Standby Phase.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
