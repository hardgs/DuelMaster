-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92450185, "Limiter Overload", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the Graveyard: Special Summon 1 \"Speed Warrior\" from your hand, Deck, or Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "speed warrior" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
