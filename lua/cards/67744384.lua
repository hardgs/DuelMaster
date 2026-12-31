-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67744384, "Tindangle Protector", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can change up to 3 face-down Defense Position monsters you control to face-up Defense Position, then if all those monsters are \"Tindangle\" monsters, you can add up to that many \"Tindangle\" cards from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tindangle" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
