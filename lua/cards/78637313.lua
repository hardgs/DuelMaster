-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78637313, "Call of Darkness", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All monsters restored with \"Monster Reborn\" are sent to the Graveyard. \"Monster Reborn\" also cannot be played as long as this card remains on the field.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
