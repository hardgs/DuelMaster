-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54455435, "Winda, Priestess of Gusto", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle with an opponent's attacking monster and sent to your Graveyard: You can Special Summon 1 \"Gusto\" Tuner monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gusto" }, kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
