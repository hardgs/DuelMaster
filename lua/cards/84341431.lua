-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84341431, "Archfiend Giant", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed by a card effect and sent to the Graveyard: You can Special Summon 1 \"Archfiend\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "archfiend" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
