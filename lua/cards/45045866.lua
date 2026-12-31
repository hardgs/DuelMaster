-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45045866, "Ocean's Keeper", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle, add 1 \"Thousand-Eyes Jellyfish\" or 1 \"Cranium Fish\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "thousand-eyes jellyfish", "cranium fish" }, race = "Fish" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
