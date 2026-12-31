-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96682430, "Mermail Abysshilde", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard: You can Special Summon 1 \"Mermail\" monster from your hand, except \"Mermail Abysshilde\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "mermail" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
