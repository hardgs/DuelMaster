-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74130411, "Biofalcon", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When a Machine-Type monster you control is destroyed by battle and sent to the Graveyard while this card is face-up on the field, you can add 1 Machine-Type monster with 1000 or less ATK from your Deck to your hand.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ race = "Machine", kind = "monster" }, g.event.card, g)) and (g.event.card ~= nil and g.event.card.baseAtk <= 1000) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", kind = "monster", atkMax = 1000 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
