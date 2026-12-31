-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79205581, "Scrubbed Raid", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Battle Phase, you can send 1 card you control to the Graveyard, except this card, to end the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
