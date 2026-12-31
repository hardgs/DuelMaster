-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54507222, "Galaxy Worm", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned while you control no other monsters: You can Special Summon 1 Level 3 or lower \"Galaxy\" Effect Monster from your Deck, but it has its effects negated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "galaxy" }, kind = "monster", levelMax = 3, isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
