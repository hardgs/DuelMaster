-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1412158, "Super Roboyarou", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Special Summon \"Super Robolady\" by returning this card from the field to the Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "super robolady" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
