-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93023136, "Fallen Angel in Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Darklord\" card.)\nSend 1 Fairy monster from your hand or face-up field to the GY; Special Summon 1 \"Darklord\" monster from your hand, Deck, or banishment, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "darklord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
