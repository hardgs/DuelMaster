-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95081386, "Three Strikes Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent controls exactly 3 cards: Activate 1 of these effects; \u{25cf} This turn, your monsters cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
