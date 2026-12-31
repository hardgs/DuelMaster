-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36916401, "Battlin' Boxing Spirits", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send the top card of your Deck to the Graveyard, then target 1 \"Battlin' Boxer\" monster in your Graveyard; Special Summon that target in face-up Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "battlin' boxer" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
