-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19590644, "Setuppercut", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a monster you control is destroyed by battle: Special Summon 1 monster from your hand or Deck with ATK less than or equal to that destroyed monster, in face-down Defense Position.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster", faceUp = false }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
