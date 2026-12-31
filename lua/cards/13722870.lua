-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13722870, "Dark Flare Knight", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle and sent to the Graveyard: Special Summon 1 \"Mirage Knight\" from your hand or Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "mirage knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
