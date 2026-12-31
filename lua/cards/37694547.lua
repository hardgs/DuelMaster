-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37694547, "Geartown", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "When this card is destroyed and sent to the Graveyard: You can Special Summon 1 \"Ancient Gear\" monster from your hand, Deck, or Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
