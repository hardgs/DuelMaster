-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81020140, "Volcanic Blaster", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed and sent to the Graveyard by battle, you can place 1 \"Volcanic\" monster in your Deck on top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "volcanic" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
