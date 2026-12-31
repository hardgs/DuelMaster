-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18478530, "Loge's Flame", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If this card in your possession is destroyed by an opponent's card effect: You can Special Summon 1 Level 5 or higher \"Valkyrie\" monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "valkyrie" }, kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
