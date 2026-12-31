-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26118970, "Red Rose Dragon", function(c)
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY as Synchro Material: You can Special Summon 1 \"Rose Dragon\" monster from your hand or Deck, except \"Red Rose Dragon\", then, if it was sent for the Synchro Summon of \"Black Rose Dragon\" or a Plant Synchro Monster, you can also add 1 \"Frozen Rose\" or 1 \"Blooming of the D",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "rose dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "frozen rose", "blooming of the darkest rose" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
