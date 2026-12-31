-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93749093, "Marshmacaron", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can Special Summon up to 2 other \"Marshmacaron\" from your hand, Deck, and/or Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "marshmacaron" }, kind = "monster", excludeSelf = true }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
