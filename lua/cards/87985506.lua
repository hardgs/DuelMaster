-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87985506, "Archfiend Playtime", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 Level 7 or lower \"Archfiend\" monster from your hand or Deck, or if you have an \"Archfiend\" Ritual Monster in your face-up Extra Deck, you can Special Summon up to 1 each of \"Royal Archfiend\", \"Duke Archfiend\", and \"Highness Archfiend\" from your hand and/or Deck instead.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "archfiend" }, kind = "monster", levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
