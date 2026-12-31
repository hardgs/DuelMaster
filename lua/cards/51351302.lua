-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51351302, "A Man with Wdjat", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When you Normal Summon this card, and during each of your Standby Phases, select 1 Set card on your opponent's side of the field. Pick it up and look at it, then return it to its original position.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
