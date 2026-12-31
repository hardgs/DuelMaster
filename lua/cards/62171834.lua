-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62171834, "Dream Mirror Phantasms", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Dream Mirror\" monster from your Deck to your hand. If \"Dream Mirror of Joy\" is in a Field Zone, all monsters you control gain 500 ATK/DEF. If \"Dream Mirror of Terror\" is in a Field Zone, all monsters your opponent controls lose 500 ATK/DEF.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dream mirror" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
    end,
  }
end)
