-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97885363, "Wattdragonfly", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by your opponent's card (either by battle or by card effect), you can Special Summon 1 \"Watt\" monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "watt" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
