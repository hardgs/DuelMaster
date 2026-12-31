-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33731070, "Beiige, Vanguard of Dark World", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is discarded to the Graveyard by a card effect: Special Summon it from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
