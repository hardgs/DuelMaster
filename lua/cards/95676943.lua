-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95676943, "Extinction on Schedule", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the Main Phase: Pay 2000 LP; make both players send all cards they control to the Graveyard at the end of the 3rd Battle Phase after this card's activation.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
