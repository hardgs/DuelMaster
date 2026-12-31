-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72714226, "Assault Dog", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard: You can Special Summon any number of \"Assault Dog\" from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "assault dog" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
