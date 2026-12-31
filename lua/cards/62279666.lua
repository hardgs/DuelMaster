-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62279666, "World Legacy's Corruption", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a face-up Link Monster you control is destroyed by battle, or leaves the field because of an opponent's card effect: You can Special Summon 1 \"World Legacy\" monster from your hand or Deck in Defense Position. You can only control 1 \"World Legacy's Corruption\".",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster", isLink = true, faceUp = true }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "world legacy" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
