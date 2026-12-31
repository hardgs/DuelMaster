-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58477767, "Queen's Pawn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when an \"Amazoness\" monster you control destroys an opponent's monster by battle and sends it to the Graveyard. Special Summon 1 Level 4 or lower \"Amazoness\" monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "amazoness" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
