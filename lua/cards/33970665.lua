-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33970665, "Guts of Steel", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Select 3 \"Scrap\" monsters in your Graveyard. Your opponent picks 1 of them, you Special Summon it to either player's side of the field, and remove the rest from play.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
