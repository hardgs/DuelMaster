-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14513016, "Ritual Beast Tamer Elder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "After you Normal Summon this card, you can Normal Summon 1 \"Ritual Beast\" monster during your Main Phase this turn, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) You can only Special Summon \"Ritual Beast Tamer Elder(s)\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
