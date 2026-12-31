-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97970833, "Last Resort", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent's monster declares an attack. You can select 1 \"Ancient City - Rainbow Ruins\" from your Deck and activate it. If your opponent had an active Field Spell Card when this card was activated, they can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
