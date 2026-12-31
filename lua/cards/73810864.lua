-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73810864, "Live\u{2606}Twin Lil-la", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned and you control no other monsters: You can Special Summon 1 \"Ki-sikil\" monster from your hand or Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "ki-sikil" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
