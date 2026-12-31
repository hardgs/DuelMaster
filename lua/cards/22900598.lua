-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22900598, "Vampire Takeover", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no card in your Field Zone and all face-up monsters you control (min. 1) are Zombie-Type: Activate 1 \"Vampire Kingdom\" directly from your Deck, then, you can Special Summon 1 DARK \"Vampire\" monster from your Graveyard in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "vampire" }, attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
